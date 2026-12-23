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
  final watch = await confirmWatchAd(context, type: type) ?? false;
  if (!watch || !context.mounted) return false;

  final controller = ref.read(gameControllerProvider.notifier);
  controller.setPaused('ad', true);
  try {
    final earned = await ads.showRewarded();
    if (!earned) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(context.l10n.watchAdUnavailable),
              duration: const Duration(seconds: 2),
            ),
          );
      }
      return false;
    }
    if (controller.grantPowerUp(type) != PowerUpResult.applied) return false;
    switch (type) {
      case PowerUpType.undo:
        controller.undo();
      case PowerUpType.shuffle:
        await controller.shuffle();
      case PowerUpType.addTube:
        controller.addTube();
    }
    return true;
  } finally {
    controller.setPaused('ad', false);
  }
}
