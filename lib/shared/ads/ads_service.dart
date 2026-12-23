import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads_config.dart';

/// Loads, shows and retries AdMob ads. Every public method is safe to call
/// on desktop, web and in widget tests: unsupported platforms no-op.
class AdsService {
  AdsService({AdsConfig? config, bool? supported})
    : config = config ?? AdsConfig.current(),
      supported = supported ?? AdsConfig.adsSupported;

  final AdsConfig config;
  final bool supported;

  bool _initialized = false;
  bool _initializing = false;
  bool _disposed = false;

  InterstitialAd? _interstitial;
  RewardedAd? _rewarded;
  bool _loadingInterstitial = false;
  bool _loadingRewarded = false;
  int _interstitialAttempt = 0;
  int _rewardedAttempt = 0;
  Timer? _interstitialRetry;
  Timer? _rewardedRetry;

  bool get isInitialized => _initialized;
  bool get isInterstitialReady => _interstitial != null;
  bool get isRewardedReady => _rewarded != null;

  /// Initializes the Mobile Ads SDK. Consent errors never block ads: if the
  /// UMP check fails, initialization still proceeds.
  Future<void> initialize() async {
    if (!supported || _initialized || _initializing || _disposed) return;
    _initializing = true;
    try {
      await _gatherConsent();
      await MobileAds.instance.initialize();
      if (_disposed) return;
      _initialized = true;
      unawaited(preloadInterstitial());
      unawaited(preloadRewarded());
    } catch (error, stack) {
      debugPrint('Ads initialize failed: $error\n$stack');
    } finally {
      _initializing = false;
    }
  }

  Future<void> _gatherConsent() async {
    try {
      final done = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () {
          try {
            ConsentForm.loadAndShowConsentFormIfRequired((_) {
              if (!done.isCompleted) done.complete();
            });
          } catch (_) {
            if (!done.isCompleted) done.complete();
          }
        },
        (_) {
          if (!done.isCompleted) done.complete();
        },
      );
      await done.future.timeout(const Duration(seconds: 8), onTimeout: () {});
    } catch (error) {
      debugPrint('Consent check failed; continuing with ads: $error');
    }
  }

  Future<void> preloadInterstitial() async {
    if (!supported ||
        _disposed ||
        _loadingInterstitial ||
        _interstitial != null) {
      return;
    }
    if (!_initialized) await initialize();
    if (!_initialized || _disposed) return;
    _loadingInterstitial = true;
    _interstitialRetry?.cancel();
    try {
      await InterstitialAd.load(
        adUnitId: config.interstitialAdUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _loadingInterstitial = false;
            if (_disposed) {
              ad.dispose();
              return;
            }
            _interstitialAttempt = 0;
            _interstitial = ad;
          },
          onAdFailedToLoad: (error) {
            _loadingInterstitial = false;
            debugPrint('Interstitial failed to load: $error');
            _scheduleInterstitialRetry();
          },
        ),
      );
    } catch (error) {
      _loadingInterstitial = false;
      debugPrint('Interstitial load threw: $error');
      _scheduleInterstitialRetry();
    }
  }

  Future<void> preloadRewarded() async {
    if (!supported || _disposed || _loadingRewarded || _rewarded != null) {
      return;
    }
    if (!_initialized) await initialize();
    if (!_initialized || _disposed) return;
    _loadingRewarded = true;
    _rewardedRetry?.cancel();
    try {
      await RewardedAd.load(
        adUnitId: config.rewardedAdUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            _loadingRewarded = false;
            if (_disposed) {
              ad.dispose();
              return;
            }
            _rewardedAttempt = 0;
            _rewarded = ad;
          },
          onAdFailedToLoad: (error) {
            _loadingRewarded = false;
            debugPrint('Rewarded ad failed to load: $error');
            _scheduleRewardedRetry();
          },
        ),
      );
    } catch (error) {
      _loadingRewarded = false;
      debugPrint('Rewarded load threw: $error');
      _scheduleRewardedRetry();
    }
  }

  /// Shows a preloaded interstitial. Returns immediately when none is ready
  /// so the player is never blocked.
  Future<void> showInterstitialIfReady() async {
    if (!supported || _disposed) return;
    final ad = _interstitial;
    if (ad == null) {
      unawaited(preloadInterstitial());
      return;
    }
    _interstitial = null;
    final done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        if (!done.isCompleted) done.complete();
        unawaited(preloadInterstitial());
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('Interstitial failed to show: $error');
        ad.dispose();
        if (!done.isCompleted) done.complete();
        unawaited(preloadInterstitial());
      },
    );
    try {
      await ad.show();
      await done.future;
    } catch (error) {
      debugPrint('Interstitial show threw: $error');
      ad.dispose();
      if (!done.isCompleted) done.complete();
      unawaited(preloadInterstitial());
    }
  }

  /// Shows a rewarded ad. Returns true only when [onUserEarnedReward] fires.
  Future<bool> showRewarded() async {
    if (!supported || _disposed) return false;
    final ad = _rewarded;
    if (ad == null) {
      unawaited(preloadRewarded());
      return false;
    }
    _rewarded = null;
    var earned = false;
    final done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        if (!done.isCompleted) done.complete();
        unawaited(preloadRewarded());
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('Rewarded ad failed to show: $error');
        ad.dispose();
        if (!done.isCompleted) done.complete();
        unawaited(preloadRewarded());
      },
    );
    try {
      await ad.show(
        onUserEarnedReward: (_, _) {
          earned = true;
        },
      );
      await done.future;
    } catch (error) {
      debugPrint('Rewarded show threw: $error');
      ad.dispose();
      if (!done.isCompleted) done.complete();
      unawaited(preloadRewarded());
      return false;
    }
    return earned;
  }

  void _scheduleInterstitialRetry() {
    if (_disposed) return;
    final delay = adsRetryDelay(_interstitialAttempt++);
    _interstitialRetry?.cancel();
    _interstitialRetry = Timer(delay, () {
      unawaited(preloadInterstitial());
    });
  }

  void _scheduleRewardedRetry() {
    if (_disposed) return;
    final delay = adsRetryDelay(_rewardedAttempt++);
    _rewardedRetry?.cancel();
    _rewardedRetry = Timer(delay, () {
      unawaited(preloadRewarded());
    });
  }

  void dispose() {
    _disposed = true;
    _interstitialRetry?.cancel();
    _rewardedRetry?.cancel();
    _interstitial?.dispose();
    _rewarded?.dispose();
    _interstitial = null;
    _rewarded = null;
  }
}

/// No-op stand-in used by widget tests so platform channels stay untouched.
class NoOpAdsService extends AdsService {
  NoOpAdsService() : super(supported: false);

  int interstitialShows = 0;
  int rewardedShows = 0;
  bool rewardNext = false;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> showInterstitialIfReady() async {
    interstitialShows++;
  }

  @override
  Future<bool> showRewarded() async {
    rewardedShows++;
    return rewardNext;
  }
}

final adsServiceProvider = Provider<AdsService>((ref) {
  final service = AdsService();
  ref.onDispose(service.dispose);
  return service;
});
