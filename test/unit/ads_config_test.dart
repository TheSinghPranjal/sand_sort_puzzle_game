import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sand_sort_puzzle_game/shared/ads/ads_config.dart';

void main() {
  group('AdsConfig ad units', () {
    test('debug and profile Android builds use Google test IDs', () {
      const config = AdsConfig(
        releaseMode: false,
        platform: TargetPlatform.android,
      );
      expect(config.bannerAdUnitId, AdsConfig.androidTestBannerAdUnitId);
      expect(
        config.interstitialAdUnitId,
        AdsConfig.androidTestInterstitialAdUnitId,
      );
      expect(config.rewardedAdUnitId, AdsConfig.androidTestRewardedAdUnitId);
      expect(config.bannerAdUnitId, 'ca-app-pub-3940256099942544/6300978111');
      expect(
        config.interstitialAdUnitId,
        'ca-app-pub-3940256099942544/1033173712',
      );
      expect(config.rewardedAdUnitId, 'ca-app-pub-3940256099942544/5224354917');
    });

    test('debug and profile iOS builds use Google iOS test IDs', () {
      const config = AdsConfig(
        releaseMode: false,
        platform: TargetPlatform.iOS,
      );
      expect(config.bannerAdUnitId, AdsConfig.iosTestBannerAdUnitId);
      expect(
        config.interstitialAdUnitId,
        AdsConfig.iosTestInterstitialAdUnitId,
      );
      expect(config.rewardedAdUnitId, AdsConfig.iosTestRewardedAdUnitId);
    });

    test('release builds use the production Sand Sort ad units', () {
      const android = AdsConfig(
        releaseMode: true,
        platform: TargetPlatform.android,
      );
      const ios = AdsConfig(releaseMode: true, platform: TargetPlatform.iOS);
      for (final config in [android, ios]) {
        expect(config.bannerAdUnitId, 'ca-app-pub-8661918790125012/9219150826');
        expect(
          config.interstitialAdUnitId,
          'ca-app-pub-8661918790125012/8602560389',
        );
        expect(
          config.rewardedAdUnitId,
          'ca-app-pub-8661918790125012/8452864065',
        );
      }
    });

    test('widget tests on the host OS do not report ads as supported', () {
      expect(AdsConfig.adsSupported, isFalse);
    });
  });

  group('adsRetryDelay', () {
    test('starts at 2s and doubles up to a 60s cap', () {
      expect(adsRetryDelay(0), const Duration(seconds: 2));
      expect(adsRetryDelay(1), const Duration(seconds: 4));
      expect(adsRetryDelay(2), const Duration(seconds: 8));
      expect(adsRetryDelay(3), const Duration(seconds: 16));
      expect(adsRetryDelay(4), const Duration(seconds: 32));
      expect(adsRetryDelay(5), const Duration(seconds: 60));
      expect(adsRetryDelay(9), const Duration(seconds: 60));
    });
  });
}
