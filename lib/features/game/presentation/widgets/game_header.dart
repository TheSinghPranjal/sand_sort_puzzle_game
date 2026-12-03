import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/game_colors.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/widgets/glossy_button.dart';
import '../../domain/models/level_config.dart';
import '../controllers/game_controller.dart';

class GameHeader extends ConsumerWidget {
  const GameHeader({
    super.key,
    required this.onRestart,
    required this.onSettings,
    required this.buttonSize,
  });

  final VoidCallback onRestart;
  final VoidCallback onSettings;
  final double buttonSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Granular selects: the header only rebuilds when these values change.
    final levelId = ref.watch(
      gameControllerProvider.select((s) => s?.currentLevel ?? 0),
    );
    final difficulty = ref.watch(
      gameControllerProvider.select((s) => s?.level.difficulty),
    );
    final mystery = ref.watch(
      gameControllerProvider.select((s) => s?.level.mystery ?? false),
    );
    final special = ref.watch(
      gameControllerProvider.select((s) => s?.level.isSpecial ?? false),
    );
    final l = context.l10n;
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          GlossyIconButton(
            icon: Icons.replay_rounded,
            size: buttonSize,
            semanticLabel: l.restartLevel,
            onTap: onRestart,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LevelIndicator(levelId: levelId),
                const SizedBox(height: 6),
                // Scales down when a translation is wider than the header.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (difficulty != null)
                        Text(
                          difficulty.localized(l).toUpperCase(),
                          style: TextStyle(
                            color: colors.accent,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      if (special) ...[
                        const SizedBox(width: 6),
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 13,
                          color: colors.gold,
                        ),
                      ],
                      if (mystery) ...[
                        const SizedBox(width: 6),
                        Text(
                          '?',
                          style: TextStyle(
                            color: colors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                      const SizedBox(width: 10),
                      const _MoveCounter(),
                      const _TimerChip(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          GlossyIconButton(
            icon: Icons.settings_rounded,
            size: buttonSize,
            semanticLabel: l.settings,
            onTap: onSettings,
          ),
        ],
      ),
    );
  }
}

class LevelIndicator extends StatelessWidget {
  const LevelIndicator({super.key, required this.levelId});
  final int levelId;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
      decoration: BoxDecoration(
        color: colors.panelTop.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.panelBorder.withValues(alpha: 0.7),
          width: 1.5,
        ),
        boxShadow: [BoxShadow(color: colors.panelGlow, blurRadius: 16)],
      ),
      child: Text(
        context.l10n.levelLabel(levelId),
        style: TextStyle(
          color: colors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w900,
          letterSpacing: 2,
        ),
      ),
    );
  }
}

class _MoveCounter extends ConsumerWidget {
  const _MoveCounter();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moves = ref.watch(
      gameControllerProvider.select((s) => s?.moveCount ?? 0),
    );
    final target = ref.watch(
      gameControllerProvider.select((s) => s?.level.moveTarget),
    );
    final over = target != null && moves > target;
    final l = context.l10n;
    return Text(
      target == null ? l.movesLabel(moves) : l.movesWithTarget(moves, target),
      style: TextStyle(
        color: over ? AppColors.danger : context.colors.textMuted,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 1,
      ),
    );
  }
}

class _TimerChip extends ConsumerWidget {
  const _TimerChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final secs = ref.watch(
      gameControllerProvider.select((s) => s?.remainingSeconds),
    );
    if (secs == null) return const SizedBox.shrink();
    final low = secs <= 15;
    final gold = context.colors.gold;
    final text = '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}';
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.timer_rounded,
            size: 14,
            color: low ? AppColors.danger : gold,
          ),
          const SizedBox(width: 3),
          Text(
            text,
            style: TextStyle(
              color: low ? AppColors.danger : gold,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small descriptor shown once when a level introduces a mechanic.
class MechanicBanner extends ConsumerWidget {
  const MechanicBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mechanic = ref.watch(
      gameControllerProvider.select(
        (s) =>
            s != null &&
                s.moveCount == 0 &&
                s.level.tutorial == TutorialType.none
            ? s.level.newMechanic
            : null,
      ),
    );
    final l = context.l10n;
    final gold = context.colors.gold;
    final text = mechanic?.localized(l);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: SizeTransition(sizeFactor: a, child: child),
      ),
      child: text == null
          ? const SizedBox(height: 0)
          : Container(
              key: ValueKey(text),
              margin: const EdgeInsets.only(top: 2),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: gold.withValues(alpha: 0.6)),
              ),
              child: Text(
                l.newMechanic(text),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: gold,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
    );
  }
}
