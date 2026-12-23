import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/ads/ads_service.dart';
import '../../../../shared/ads/rewarded_power_up.dart';
import '../../../../shared/audio/audio_service.dart';
import '../../../../shared/widgets/glossy_button.dart';
import '../../domain/models/level_config.dart';
import '../controllers/game_controller.dart';

class PowerUpBar extends ConsumerWidget {
  const PowerUpBar({
    super.key,
    required this.buttonKeys,
    required this.buttonSize,
  });

  final Map<PowerUpType, GlobalKey> buttonKeys;
  final double buttonSize;

  void _feedback(BuildContext context, PowerUpResult r, PowerUpType type) {
    final l = context.l10n;
    final msg = switch (r) {
      PowerUpResult.noUsesLeft => switch (type) {
        PowerUpType.undo => l.noUndosLeft,
        PowerUpType.shuffle => l.noShufflesLeft,
        PowerUpType.addTube => l.noExtraTubesLeft,
      },
      PowerUpResult.nothingToUndo => l.nothingToUndo,
      _ => null,
    };
    if (msg == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final available = ref.watch(
      gameControllerProvider.select(
        (s) => s?.level.availablePowerUps ?? const {},
      ),
    );
    final undo = ref.watch(
      gameControllerProvider.select((s) => s?.undoRemaining ?? 0),
    );
    final hasHistory = ref.watch(
      gameControllerProvider.select(
        (s) => (s?.undoHistory.isNotEmpty) ?? false,
      ),
    );
    final shuffle = ref.watch(
      gameControllerProvider.select((s) => s?.shuffleRemaining ?? 0),
    );
    final add = ref.watch(
      gameControllerProvider.select((s) => s?.addTubeRemaining ?? 0),
    );
    final busy = ref.watch(
      gameControllerProvider.select((s) => s?.isBusy ?? false),
    );
    if (available.isEmpty) return const SizedBox.shrink();
    final c = ref.read(gameControllerProvider.notifier);
    final adsSupported = ref.read(adsServiceProvider).supported;
    final l = context.l10n;

    Future<void> onExhausted(PowerUpType type) async {
      if (adsSupported) {
        await offerRewardedPowerUp(context: context, ref: ref, type: type);
        return;
      }
      _feedback(context, PowerUpResult.noUsesLeft, type);
    }

    Widget button(
      PowerUpType type,
      IconData icon,
      String label,
      int count,
      bool enabled,
      VoidCallback onTap,
    ) {
      if (!available.contains(type)) return const SizedBox.shrink();
      return KeyedSubtree(
        key: buttonKeys[type],
        child: GlossyIconButton(
          icon: icon,
          size: buttonSize,
          label: label,
          semanticLabel: l.powerUpSemantics(label, count),
          badge: count,
          enabled: enabled && !busy,
          onTap: onTap,
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        button(
          PowerUpType.undo,
          Icons.undo_rounded,
          l.undo,
          undo,
          (undo > 0 && hasHistory) || (adsSupported && undo <= 0 && hasHistory),
          () async {
            if (undo <= 0 && hasHistory) {
              await onExhausted(PowerUpType.undo);
              return;
            }
            _feedback(context, c.undo(), PowerUpType.undo);
          },
        ),
        button(
          PowerUpType.shuffle,
          Icons.shuffle_rounded,
          l.shuffle,
          shuffle,
          shuffle > 0 || adsSupported,
          () async {
            if (shuffle <= 0) {
              await onExhausted(PowerUpType.shuffle);
              return;
            }
            final r = await c.shuffle();
            if (context.mounted) _feedback(context, r, PowerUpType.shuffle);
          },
        ),
        button(
          PowerUpType.addTube,
          Icons.add_rounded,
          l.addTube,
          add,
          add > 0 || adsSupported,
          () async {
            if (add <= 0) {
              await onExhausted(PowerUpType.addTube);
              return;
            }
            final r = c.addTube();
            if (r != PowerUpResult.applied) {
              ref.read(audioServiceProvider).play(Sfx.invalid);
            }
            _feedback(context, r, PowerUpType.addTube);
          },
        ),
      ],
    );
  }
}
