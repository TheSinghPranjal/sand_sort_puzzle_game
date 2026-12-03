import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import 'board_layout.dart';
import 'glass_tube_widget.dart';
import 'pour_geometry.dart';
import 'sand_painter.dart';

/// A test tube in mid-air, tilted to pour sand over its lip.
///
/// [lip] is where the pouring corner is on the board; the tube rotates about
/// it. [dir] is +1 when the tube pours to the right (tube body to the left of
/// the lip) and -1 when it pours to the left. [volume] is the sand still in
/// the tube, in layers; the part of it above [restLayers] is the colour that
/// is being poured out ([colorId]).
class PouringTube extends StatelessWidget {
  const PouringTube({
    super.key,
    required this.layout,
    required this.restLayers,
    required this.colorId,
    required this.volume,
    required this.theta,
    required this.dir,
    required this.lip,
    this.selected = true,
  });

  final BoardLayout layout;
  final List<int?> restLayers;
  final int colorId;
  final double volume;
  final double theta;
  final int dir;
  final Offset lip;

  /// Draw the glass highlighted (the tube is "in hand").
  final bool selected;

  /// Sand area for [volume] layers in the tube's rectangle model.
  static double sandArea(BoardLayout l, double volume) =>
      l.tubeWidth *
      (volume * l.sandSpacing + l.unit * BoardLayout.bottomPadUnits);

  @override
  Widget build(BuildContext context) {
    final w = layout.tubeWidth;
    final h = layout.tubeHeight;
    final geo = PourGeometry(w, h);
    final mirror = dir < 0;
    final s = geo.surfaceOffset(theta, sandArea(layout, volume));
    final clip = geo.halfPlane(theta, s, mirror: mirror);

    // Highlight along the tilted surface.
    final n = Offset(math.sin(theta), math.cos(theta));
    final t = Offset(math.cos(theta), -math.sin(theta));
    final c = n * s;
    Offset m(Offset p) => mirror ? Offset(w - p.dx, p.dy) : p;
    final surface = (m(c + t * (w + h)), m(c - t * (w + h)));

    final lipLocal = Offset(mirror ? 0 : w, 0);
    final matrix = Matrix4.identity()
      ..translateByDouble(lip.dx, lip.dy, 0, 1)
      ..rotateZ(dir * theta)
      ..translateByDouble(-lipLocal.dx, -lipLocal.dy, 0, 1);

    return Positioned(
      left: 0,
      top: 0,
      width: w,
      height: h,
      child: IgnorePointer(
        child: Transform(
          transform: matrix,
          child: SizedBox(
            width: w,
            height: h,
            child: CustomPaint(
              painter: GlassTubeBackPainter(selected: selected),
              foregroundPainter: GlassTubeFrontPainter(selected: selected),
              child: CustomPaint(
                size: Size(w, h),
                painter: SandPainter(
                  layers: restLayers,
                  unit: layout.unit,
                  slumpColorId: colorId,
                  clip: clip,
                  surface: surface,
                  surfaceColorId: colorId,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The thin stream of sand falling from the lip to the surface of the target.
class SandStreamPainter extends CustomPainter {
  SandStreamPainter({
    required this.from,
    required this.toY,
    required this.width,
    required this.colorId,
    required this.phase,
  });

  final Offset from;
  final double toY;
  final double width;
  final int colorId;

  /// Monotonic value used to scroll the grains down the stream.
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    if (width <= 0.3 || toY <= from.dy) return;
    final spec = AppColors.sand(colorId);
    final rect = Rect.fromLTRB(
      from.dx - width / 2,
      from.dy,
      from.dx + width / 2,
      toY,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(width / 2)),
      Paint()
        ..shader = LinearGradient(
          colors: [
            Color.lerp(spec.primary, spec.shadow, 0.35)!,
            Color.lerp(spec.primary, spec.highlight, 0.3)!,
            Color.lerp(spec.primary, spec.shadow, 0.35)!,
          ],
        ).createShader(rect),
    );

    // Falling grains: dashes that scroll downwards.
    final grain = Paint()
      ..strokeWidth = math.max(1.0, width * 0.22)
      ..strokeCap = StrokeCap.round
      ..color = spec.highlight.withValues(alpha: 0.85);
    final step = math.max(6.0, width * 1.6);
    final offset = (phase * step * 5) % step;
    for (var y = rect.top + offset; y < rect.bottom - 2; y += step) {
      final dx = math.sin(y * 0.7) * width * 0.22;
      canvas.drawLine(
        Offset(from.dx + dx, y),
        Offset(from.dx + dx, math.min(y + step * 0.4, rect.bottom)),
        grain,
      );
    }

    // Little mound where the stream lands.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(from.dx, toY),
        width: width * 3.2,
        height: width * 1.1,
      ),
      Paint()..color = spec.primary,
    );
  }

  @override
  bool shouldRepaint(SandStreamPainter old) => true;
}
