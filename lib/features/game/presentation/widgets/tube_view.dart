import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/game_constants.dart';
import '../../../../shared/animations/sparkle_painter.dart';
import '../../domain/models/tube.dart';
import 'board_layout.dart';
import 'glass_tube_widget.dart';
import 'sand_painter.dart';

/// One test-tube column: glass, layered sand, lift on selection, shake on an
/// invalid move, pop-in (shuffle/undo), entrance (add tube), a cork once the
/// tube is complete, and the completion sparkle.
class TubeView extends StatefulWidget {
  const TubeView({
    super.key,
    required this.tube,
    required this.layout,
    required this.onTap,
    this.selected = false,
    this.incomingCount = 0,
    this.incomingProgress = 1,
    this.shakeSeq = 0,
    this.popSeq = 0,
    this.celebrateSeq = 0,
    this.animateEntrance = false,
    this.completeColorId,
    this.hiddenIds = const {},
  });

  final Tube tube;
  final BoardLayout layout;
  final VoidCallback onTap;
  final bool selected;

  /// The top [incomingCount] layers of [tube] are sand still being poured in
  /// from another tube; they are only [incomingProgress] (0..1) filled.
  final int incomingCount;
  final double incomingProgress;
  final int shakeSeq;
  final int popSeq;
  final int celebrateSeq;
  final bool animateEntrance;

  /// Color of a completed tube (draws a soft glow and a cork), or null.
  final int? completeColorId;

  /// Mystery layers in this tube that are still drawn as "?".
  final Set<int> hiddenIds;

  @override
  State<TubeView> createState() => _TubeViewState();
}

class _TubeViewState extends State<TubeView> with TickerProviderStateMixin {
  late final AnimationController _lift;
  late final AnimationController _shake;
  late final AnimationController _pop;
  late final AnimationController _enter;
  late final AnimationController _sparkle;

  @override
  void initState() {
    super.initState();
    _lift = AnimationController(
      vsync: this,
      duration: GameConstants.liftAnimation,
      value: widget.selected ? 1 : 0,
    );
    _shake = AnimationController(
      vsync: this,
      duration: GameConstants.shakeAnimation,
      value: 1,
    );
    _pop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
      value: 1,
    );
    _enter = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
      value: 1,
    );
    _sparkle = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
      value: 1,
    );
    if (widget.animateEntrance) _enter.forward(from: 0);
    if (widget.popSeq != 0) _pop.forward(from: 0);
  }

  @override
  void didUpdateWidget(TubeView old) {
    super.didUpdateWidget(old);
    if (widget.selected != old.selected) {
      if (widget.selected) {
        _lift.forward();
      } else if (old.tube.topSand?.id != widget.tube.topSand?.id) {
        _lift.value = 0; // the tube left to pour: no drop-back animation
      } else {
        _lift.reverse();
      }
    }
    if (widget.shakeSeq != old.shakeSeq) _shake.forward(from: 0);
    if (widget.popSeq != old.popSeq) _pop.forward(from: 0);
    if (widget.celebrateSeq != old.celebrateSeq) _sparkle.forward(from: 0);
  }

  @override
  void dispose() {
    _lift.dispose();
    _shake.dispose();
    _pop.dispose();
    _enter.dispose();
    _sparkle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.layout;
    final u = l.unit;
    final tubeRect = l.tubeRectInColumn;
    final glow = widget.completeColorId == null
        ? null
        : AppColors.sand(widget.completeColorId!).highlight;
    final complete = widget.completeColorId != null;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: Listenable.merge([_shake, _enter]),
        builder: (context, child) {
          final s = _shake.value;
          final dx = s >= 1
              ? 0.0
              : math.sin(s * math.pi * 6) * (1 - s) * u * 0.22;
          final e = Curves.easeOutBack.transform(_enter.value);
          return Opacity(
            opacity: _enter.value.clamp(0.0, 1.0),
            child: Transform(
              alignment: Alignment.bottomCenter,
              transform: Matrix4.translationValues(dx, (1 - e) * u, 0)
                ..multiply(
                  Matrix4.diagonal3Values(0.6 + 0.4 * e, 0.6 + 0.4 * e, 1),
                ),
              child: child,
            ),
          );
        },
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: Listenable.merge([_lift, _pop, _sparkle]),
            builder: (context, _) {
              final liftT = Curves.easeOut.transform(_lift.value);
              final layers = <int?>[
                for (final b in widget.tube.layers)
                  widget.hiddenIds.contains(b.id) ? null : b.colorId,
              ];
              final tube = Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fromRect(
                    rect: tubeRect,
                    child: CustomPaint(
                      painter: GlassTubeBackPainter(
                        selected: widget.selected,
                        glowColor: glow,
                      ),
                    ),
                  ),
                  Positioned.fromRect(
                    rect: tubeRect,
                    child: CustomPaint(
                      painter: SandPainter(
                        layers: layers,
                        unit: u,
                        reveal: Curves.easeOutCubic.transform(_pop.value),
                        partialCount: widget.incomingCount,
                        partialFraction: widget.incomingProgress,
                      ),
                    ),
                  ),
                  Positioned.fromRect(
                    rect: tubeRect,
                    child: CustomPaint(
                      painter: GlassTubeFrontPainter(
                        selected: widget.selected,
                        glowColor: glow,
                      ),
                    ),
                  ),
                  // Cork on a finished tube.
                  Positioned(
                    left: tubeRect.center.dx - tubeRect.width * 0.36,
                    top: tubeRect.top - u * 0.34,
                    width: tubeRect.width * 0.72,
                    height: u * 0.5,
                    child: AnimatedScale(
                      scale: complete ? 1 : 0,
                      alignment: Alignment.bottomCenter,
                      duration: const Duration(milliseconds: 360),
                      curve: Curves.easeOutBack,
                      child: const _Cork(),
                    ),
                  ),
                ],
              );
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Transform.translate(
                    offset: Offset(0, -l.liftOffset * liftT),
                    child: tube,
                  ),
                  if (_sparkle.value < 1)
                    Positioned.fill(
                      child: CustomPaint(
                        painter: SparklePainter(
                          t: _sparkle.value,
                          origin: Offset(l.columnWidth / 2, l.liftSpace),
                          color: glow ?? AppColors.gold,
                          radius: u * 1.4,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Cork extends StatelessWidget {
  const _Cork();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFD98A), Color(0xFFD9972E), Color(0xFF9C5F16)],
        ),
        border: Border.all(color: const Color(0xFF6B3E0C), width: 1),
      ),
    );
  }
}
