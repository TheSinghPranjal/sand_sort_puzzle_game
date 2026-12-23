import 'package:flutter_test/flutter_test.dart';
import 'package:sand_sort_puzzle_game/shared/ads/ads_service.dart';

void main() {
  test('initialize is a no-op on unsupported platforms', () async {
    final ads = AdsService(supported: false);
    await ads.initialize();
    expect(ads.isInitialized, isFalse);
    expect(ads.supported, isFalse);
    ads.dispose();
  });

  test('showing ads without a load never throws or grants a reward', () async {
    final ads = AdsService(supported: false);
    await ads.showInterstitialIfReady();
    expect(await ads.showRewarded(), isFalse);
    expect(ads.isInterstitialReady, isFalse);
    expect(ads.isRewardedReady, isFalse);
    ads.dispose();
  });

  test('NoOpAdsService records show attempts for widget tests', () async {
    final ads = NoOpAdsService();
    await ads.initialize();
    await ads.showInterstitialIfReady();
    expect(await ads.showRewarded(), isFalse);
    ads.rewardNext = true;
    expect(await ads.showRewarded(), isTrue);
    expect(ads.interstitialShows, 1);
    expect(ads.rewardedShows, 2);
  });
}
