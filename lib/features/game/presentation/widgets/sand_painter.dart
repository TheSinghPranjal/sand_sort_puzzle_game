import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'dart:ui' show PointMode;
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import 'board_layout.dart';
import 'glass_tube_widget.dart';

/// Colour of a layer whose sand colour is still hidden (mystery levels).
const _mysteryColor = Color(0xFF3B3566);

/// Paints the sand inside a test tube.
///
/// [size] is the tube rectangle. [layers] are colour ids, bottom -> top
/// (`null` = hidden mystery layer). Neighbouring layers of one colour merge
/// into a single block, like real sand.
///
/// * [reveal] grows the whole stack from the bottom (0..1) - shuffle/undo pop.
/// * The top [partialCount] layers are only [partialFraction] filled - sand
///   that is still pouring in.
/// * [slumpColorId] fills the whole tube with one colour underneath the layers
///   (the poured colour slumping against the walls of a tilted tube).
/// * [clip] cuts the sand to a region (the level surface of a tilted tube).
class SandPainter extends CustomPainter {
  SandPainter({
    required this.layers,
    required this.unit,
    this.reveal = 1,
    this.partialCount = 0,
    this.partialFraction = 1,
    this.slumpColorId,
    this.clip,
    this.surface,
    this.surfaceColorId,
  });

  final List<int?> layers;
  final double unit;
  final double reveal;
  final int partialCount;
  final double partialFraction;
  final int? slumpColorId;
  final Path? clip;

  /// Optional end points of the sand surface line (tube frame), highlighted
  /// when the surface is tilted. [surfaceColorId] tints it.
  final (Offset, Offset)? surface;
  final int? surfaceColorId;

  static Rect _fullRect(Size size) => Offset.zero & size;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final baseline = h - unit * BoardLayout.bottomPadUnits;
    final sp = unit * BoardLayout.spacingUnits;

    canvas.save();
    canvas.clipPath(tubePath(size));
    if (clip != null) canvas.clipPath(clip!);

    if (slumpColorId != null) {
      _block(canvas, _fullRect(size), _fullRect(size), slumpColorId, 9001);
    }

    final n = layers.length;
    final eff = (n - partialCount + partialFraction * partialCount) * reveal;

    var i = 0;
    while (i < n && i < eff) {
      var j = i;
      final c = layers[i];
      while (c != null && j + 1 < n && layers[j + 1] == c) {
        j++;
      }
      final bottom = i == 0 ? h : baseline - i * sp;
      final fullTop = baseline - (j + 1) * sp;
      final visTop = baseline - math.min(j + 1.0, eff) * sp;
      final isSurface = j == n - 1 || j + 1 >= eff;
      _block(
        canvas,
        Rect.fromLTRB(0, fullTop, w, bottom),
        Rect.fromLTRB(0, visTop, w, bottom),
        c,
        i * 131 + (c ?? -1) * 17,
        surfaceEdge: isSurface,
        topIsHidden: c == null,
      );
      i = j + 1;
    }

    final s = surface;
    if (s != null) {
      final spec = AppColors.sand(surfaceColorId ?? 0);
      canvas.drawLine(
        s.$1,
        s.$2,
        Paint()
          ..strokeWidth = unit * 0.07
          ..color = spec.highlight.withValues(alpha: 0.7),
      );
    }
    canvas.restore();
  }

  /// One solid block of sand. [full] is the rect it occupies when complete
  /// (grain is laid out against it so it does not shimmer while growing);
  /// [visible] is the part drawn right now.
  void _block(
    Canvas canvas,
    Rect full,
    Rect visible,
    int? colorId,
    int seed, {
    bool surfaceEdge = false,
    bool topIsHidden = false,
  }) {
    if (visible.height <= 0.2) return;
    final spec = colorId == null ? null : AppColors.sand(colorId);
    final primary = spec?.primary ?? _mysteryColor;
    final light = spec == null
        ? const Color(0xFF55508A)
        : Color.lerp(spec.primary, spec.highlight, 0.55)!;
    final dark = spec == null
        ? const Color(0xFF26214A)
        : Color.lerp(spec.primary, spec.shadow, 0.6)!;

    // Cylindrical shading: darker toward the glass walls, a soft light band.
    canvas.drawRect(
      visible,
      Paint()
        ..shader = LinearGradient(
          colors: [
            Color.lerp(primary, dark, 0.7)!,
            primary,
            Color.lerp(primary, light, 0.25)!,
            primary,
            Color.lerp(primary, dark, 0.8)!,
          ],
          stops: const [0.0, 0.2, 0.42, 0.74, 1.0],
        ).createShader(full),
    );

    // Grain.
    canvas.save();
    canvas.clipRect(visible);
    final grains = _grainFor(seed, full, unit);
    final lights = grains.$1;
    final darks = grains.$2;
    final dot = math.max(1.0, unit * 0.05);
    canvas.drawPoints(
      PointMode.points,
      lights,
      Paint()
        ..strokeWidth = dot
        ..strokeCap = StrokeCap.round
        ..color = light.withValues(alpha: 0.55),
    );
    canvas.drawPoints(
      PointMode.points,
      darks,
      Paint()
        ..strokeWidth = dot
        ..strokeCap = StrokeCap.round
        ..color = dark.withValues(alpha: 0.5),
    );
    canvas.restore();

    // Boundary shading so neighbouring colours separate cleanly.
    canvas.drawLine(
      Offset(visible.left, visible.bottom),
      Offset(visible.right, visible.bottom),
      Paint()
        ..strokeWidth = unit * 0.05
        ..color = const Color(0x33000000),
    );
    if (surfaceEdge) {
      canvas.drawRect(
        Rect.fromLTWH(
          visible.left,
          visible.top,
          visible.width,
          math.min(unit * 0.09, visible.height),
        ),
        Paint()..color = light.withValues(alpha: 0.5),
      );
    }

    if (topIsHidden) {
      final tp = TextPainter(
        text: TextSpan(
          text: '?',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: unit * 0.62,
            fontWeight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final c = Offset(
        full.center.dx - tp.width / 2,
        (full.top + full.height / 2) - tp.height / 2,
      );
      if (visible.top <= full.top + 0.5) tp.paint(canvas, c);
    }
  }

  /// Grain positions are deterministic per block, so cache them instead of
  /// regenerating hundreds of random points on every animation frame.
  static final _grainCache = <int, (List<Offset>, List<Offset>)>{};

  static (List<Offset>, List<Offset>) _grainFor(
    int seed,
    Rect full,
    double unit,
  ) {
    final key = Object.hash(seed, full.left, full.top, full.width, full.height);
    final hit = _grainCache[key];
    if (hit != null) return hit;
    if (_grainCache.length > 400) _grainCache.clear();
    final rnd = math.Random(seed);
    final count = (full.width * full.height / (unit * unit) * 16)
        .clamp(8, 160)
        .toInt();
    final lights = <Offset>[];
    final darks = <Offset>[];
    for (var k = 0; k < count; k++) {
      final p = Offset(
        full.left + rnd.nextDouble() * full.width,
        full.top + rnd.nextDouble() * full.height,
      );
      (k.isEven ? lights : darks).add(p);
    }
    return _grainCache[key] = (lights, darks);
  }

  @override
  bool shouldRepaint(SandPainter old) =>
      !listEquals(old.layers, layers) ||
      old.unit != unit ||
      old.reveal != reveal ||
      old.partialCount != partialCount ||
      old.partialFraction != partialFraction ||
      old.slumpColorId != slumpColorId ||
      old.clip != clip ||
      old.surface != surface;
}

/// A complete, non-interactive test tube (glass + sand). Used on the home
/// screen and in tests; the game board composes the same layers itself.
class SandTube extends StatelessWidget {
  const SandTube({
    super.key,
    required this.width,
    required this.height,
    required this.layers,
    required this.unit,
    this.selected = false,
    this.glowColor,
  });

  final double width;
  final double height;
  final List<int?> layers;
  final double unit;
  final bool selected;
  final Color? glowColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: GlassTubeBackPainter(selected: selected, glowColor: glowColor),
        foregroundPainter: GlassTubeFrontPainter(
          selected: selected,
          glowColor: glowColor,
        ),
        child: CustomPaint(
          size: Size(width, height),
          painter: SandPainter(layers: layers, unit: unit),
        ),
      ),
    );
  }
}
