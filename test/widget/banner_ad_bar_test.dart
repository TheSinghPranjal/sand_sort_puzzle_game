import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
// The plugin's codec is needed to simulate native ad events.
// ignore: implementation_imports
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:sand_sort_puzzle_game/shared/ads/ads_service.dart';
import 'package:sand_sort_puzzle_game/shared/ads/banner_ad_bar.dart';

class _ReadyAds extends NoOpAdsService {
  _ReadyAds() : super(supported: true);

  @override
  bool get isInitialized => true;
}

void main() {
  testWidgets('a failed banner waits for the backoff before retrying', (
    tester,
  ) async {
    final loads = <int>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(instanceManager.channel, (call) async {
      if (call.method == 'loadBannerAd') {
        loads.add((call.arguments as Map)['adId'] as int);
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(instanceManager.channel, null),
    );

    Future<void> failLastLoad() => messenger.handlePlatformMessage(
      instanceManager.channel.name,
      instanceManager.channel.codec.encodeMethodCall(
        MethodCall('onAdEvent', {
          'adId': loads.last,
          'eventName': 'onAdFailedToLoad',
          'loadAdError': LoadAdError(3, 'test', 'No fill', null),
        }),
      ),
      (_) {},
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [adsServiceProvider.overrideWithValue(_ReadyAds())],
        child: const MaterialApp(home: BannerAdBar()),
      ),
    );
    await tester.pump();
    expect(loads, hasLength(1));

    await failLastLoad();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(loads, hasLength(1), reason: 'must not reload before 2s');

    await tester.pump(const Duration(milliseconds: 1100));
    await tester.pump();
    expect(loads, hasLength(2));

    await tester.pumpWidget(const SizedBox()); // cancels timers
  });
}
