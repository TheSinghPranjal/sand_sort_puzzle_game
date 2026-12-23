import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads_config.dart';
import 'ads_service.dart';

/// Anchored banner pinned under the app content. Hidden until an ad loads,
/// and retried with exponential backoff after a failure.
class BannerAdBar extends ConsumerStatefulWidget {
  const BannerAdBar({super.key});

  @override
  ConsumerState<BannerAdBar> createState() => _BannerAdBarState();
}

class _BannerAdBarState extends ConsumerState<BannerAdBar> {
  BannerAd? _banner;
  bool _loading = false;
  int _attempt = 0;
  Timer? _retry;
  int? _loadedWidth;

  AdsService get _ads => ref.read(adsServiceProvider);

  @override
  void dispose() {
    _retry?.cancel();
    _banner?.dispose();
    super.dispose();
  }

  Future<void> _load(int width) async {
    if (!_ads.supported || _loading || width <= 0) return;
    _loading = true;
    _retry?.cancel();
    try {
      await _ads.initialize();
      if (!mounted || !_ads.isInitialized) {
        _loading = false;
        _scheduleRetry(width);
        return;
      }
      if (!mounted) {
        _loading = false;
        return;
      }
      // Standard 320x50 banner: compact enough to sit under gameplay
      // without covering the board or power-up controls.
      final ad = BannerAd(
        adUnitId: _ads.config.bannerAdUnitId,
        size: AdSize.banner,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (!mounted) {
              ad.dispose();
              return;
            }
            setState(() {
              _banner?.dispose();
              _banner = ad as BannerAd;
              _attempt = 0;
              _loadedWidth = width;
              _loading = false;
            });
          },
          onAdFailedToLoad: (ad, error) {
            debugPrint('Banner failed to load: $error');
            ad.dispose();
            _loading = false;
            if (mounted) {
              setState(() => _banner = null);
              _scheduleRetry(width);
            }
          },
        ),
      );
      await ad.load();
    } catch (error) {
      debugPrint('Banner load threw: $error');
      _loading = false;
      if (mounted) _scheduleRetry(width);
    }
  }

  void _scheduleRetry(int width) {
    if (!mounted || !_ads.supported) return;
    final delay = adsRetryDelay(_attempt++);
    _retry?.cancel();
    _retry = Timer(delay, () {
      if (mounted) unawaited(_load(width));
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_ads.supported) return const SizedBox.shrink();
    final width = MediaQuery.sizeOf(context).width.truncate();
    // While a retry is pending, rebuilds must not cut the backoff short.
    final retryPending = _retry?.isActive ?? false;
    if (_banner == null && !_loading && !retryPending) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_load(width));
      });
    } else if (_banner != null &&
        _loadedWidth != null &&
        (width - _loadedWidth!).abs() > 32) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _banner?.dispose();
        setState(() {
          _banner = null;
          _loadedWidth = null;
        });
        unawaited(_load(width));
      });
    }

    final banner = _banner;
    if (banner == null) return const SizedBox.shrink();
    return SafeArea(
      top: false,
      child: ColoredBox(
        color: Theme.of(context).colorScheme.surface,
        child: Center(
          child: SizedBox(
            width: banner.size.width.toDouble(),
            height: banner.size.height.toDouble(),
            child: AdWidget(ad: banner),
          ),
        ),
      ),
    );
  }
}

/// Places [child] above a persistent banner without covering gameplay.
class AdsAppShell extends StatelessWidget {
  const AdsAppShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: child),
        const BannerAdBar(),
      ],
    );
  }
}
