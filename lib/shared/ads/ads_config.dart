import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// AdMob IDs and platform helpers.
///
/// Release Android builds use the production ad units. Debug and profile
/// builds always use Google's official demo units so test traffic never
/// hits the live AdMob account. iOS currently reuses the Android App ID as
/// a placeholder; replace it (and the iOS release ad units) before an App
/// Store submission.
class AdsConfig {
  const AdsConfig({required this.releaseMode, required this.platform});

  /// Live configuration for the running app.
  factory AdsConfig.current() =>
      AdsConfig(releaseMode: kReleaseMode, platform: defaultTargetPlatform);

  final bool releaseMode;
  final TargetPlatform platform;

  static const androidAppId = 'ca-app-pub-8661918790125012~2892435689';

  /// Placeholder until a dedicated iOS AdMob app is created.
  static const iosAppId = androidAppId;

  static const releaseBannerAdUnitId = 'ca-app-pub-8661918790125012/9219150826';
  static const releaseInterstitialAdUnitId =
      'ca-app-pub-8661918790125012/8602560389';
  static const releaseRewardedAdUnitId =
      'ca-app-pub-8661918790125012/8452864065';

  // Google demo / test ad units. Never ship these in a store release.
  static const androidTestBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';
  static const androidTestInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';
  static const androidTestRewardedAdUnitId =
      'ca-app-pub-3940256099942544/5224354917';
  static const iosTestBannerAdUnitId = 'ca-app-pub-3940256099942544/2934735716';
  static const iosTestInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/4411468910';
  static const iosTestRewardedAdUnitId =
      'ca-app-pub-3940256099942544/1712485313';

  bool get isIos => platform == TargetPlatform.iOS;

  String get bannerAdUnitId {
    if (!releaseMode) {
      return isIos ? iosTestBannerAdUnitId : androidTestBannerAdUnitId;
    }
    return releaseBannerAdUnitId;
  }

  String get interstitialAdUnitId {
    if (!releaseMode) {
      return isIos
          ? iosTestInterstitialAdUnitId
          : androidTestInterstitialAdUnitId;
    }
    return releaseInterstitialAdUnitId;
  }

  String get rewardedAdUnitId {
    if (!releaseMode) {
      return isIos ? iosTestRewardedAdUnitId : androidTestRewardedAdUnitId;
    }
    return releaseRewardedAdUnitId;
  }

  /// True only on Android and iOS devices. Widget tests run on the host OS,
  /// so this stays false and platform channels are never touched.
  static bool get adsSupported {
    if (kIsWeb) return false;
    try {
      return Platform.isAndroid || Platform.isIOS;
    } catch (_) {
      return false;
    }
  }
}

/// Exponential backoff for failed ad loads: 2s, 4s, 8s, ... capped at 60s.
Duration adsRetryDelay(int attempt) {
  final shift = attempt.clamp(0, 5);
  final seconds = 2 << shift;
  return Duration(seconds: seconds > 60 ? 60 : seconds);
}
