import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/game/domain/models/level_config.dart';
import '../../features/game/presentation/controllers/game_controller.dart';
import '../../features/game/presentation/widgets/game_dialogs.dart';
import '../../l10n/l10n.dart';
import 'ads_service.dart';

/// Offers a rewarded ad that grants one extra [type] use, then applies it.
///
/// The reward is granted only after [AdsService.showRewarded] reports that
/// the user earned it. Failures never consume a use or block play.
Future<bool> offerRewardedPowerUp({
  required BuildContext context,
  required WidgetRef ref,
  required PowerUpType type,
}) async {
  final ads = ref.read(adsServiceProvider);
  if (!ads.supported) return false;
  final controller = ref.read(gameControllerProvider.notifier);
  var granted = false;
  // Paused from the confirmation on, so timed levels do not tick meanwhile.
  controller.setPaused('ad', true);
  try {
    final watch = await confirmWatchAd(context, type: type) ?? false;
    if (!watch || !context.mounted) return false;
    if (await ads.showRewarded()) {
      granted = controller.grantPowerUp(type) == PowerUpResult.applied;
    } else if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(context.l10n.watchAdUnavailable),
            duration: const Duration(seconds: 2),
          ),
        );
    }
  } finally {
    controller.setPaused('ad', false);
  }
  if (!granted) return false;

  // Power-ups are refused while the game is paused, and on Android the ad can
  // report its dismissal just before the app is resumed. If that never
  // settles, the granted use stays available on the button.
  for (var i = 0; i < 20 && controller.isPaused; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  final result = switch (type) {
    PowerUpType.undo => controller.undo(),
    PowerUpType.shuffle => await controller.shuffle(),
    PowerUpType.addTube => controller.addTube(),
  };
  return result == PowerUpResult.applied;
}
