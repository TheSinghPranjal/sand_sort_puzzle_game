import 'dart:math' as math;

import 'package:flutter/animation.dart';

import '../../domain/models/game_state.dart';
import 'board_layout.dart';
import 'pour_geometry.dart';
import 'pouring_tube.dart';

/// Where the pouring tube is at one instant of the animation.
class PourPose {
  const PourPose({
    required this.lip,
    required this.theta,
    required this.volume,
    required this.poured,
    required this.stream,
    required this.raised,
  });

  /// Board position of the corner the tube pours over.
  final Offset lip;

  /// Tilt in radians (always >= 0; direction comes from [PourPlan.dir]).
  final double theta;

  /// Sand left in the tube, in layers.
  final double volume;

  /// Fraction (0..1) of the moving sand that has landed in the target.
  final double poured;

  /// Stream strength 0..1 (0 = no sand falling).
  final double stream;

  /// True while the tube is held up (false for the final settle).
  final bool raised;
}

/// The whole choreography of one move, planned up front from the final model:
///
/// 1. **Approach** - the source tube rises, glides over the target and starts
///    to tilt until the sand reaches its lip.
/// 2. **Pour** - the tube keeps tilting as it empties; a stream of sand falls
///    into the target and its sand level rises.
/// 3. **Return** - the tube straightens and settles back where it came from.
///
/// The game model has already applied the move when the plan is built, so the
/// animation can never put the game in a wrong state.
class PourPlan {
  PourPlan._({
    required this.from,
    required this.to,
    required this.k,
    required this.colorId,
    required this.rest,
    required this.toBefore,
    required this.dir,
    required this.startLip,
    required this.pourLip,
    required this.homeLip,
    required this.thetaStart,
    required this.thetaEnd,
    required this.geo,
    required this.areaOf,
    required this.approachMs,
    required this.pourMs,
    required this.returnMs,
    required this.arc,
  });

  final int from;
  final int to;

  /// Number of sand layers that move.
  final int k;
  final int colorId;

  /// Layers that stay in the source tube (hidden mystery layers are null).
  final List<int?> rest;

  /// Layers the target held before the move.
  final int toBefore;

  /// +1: pours to the right (tube body on the left of the lip), -1: mirrored.
  final int dir;
  final Offset startLip;
  final Offset pourLip;
  final Offset homeLip;
  final double thetaStart;
  final double thetaEnd;
  final PourGeometry geo;
  final double Function(double volume) areaOf;
  final double approachMs;
  final double pourMs;
  final double returnMs;
  final double arc;

  int get totalMs => (approachMs + pourMs + returnMs).round();

  double get _v0 => (rest.length + k).toDouble();
  double get _v1 => rest.length.toDouble();

  static PourPlan? build(SandPouredEvent e, GameState s, BoardLayout l) {
    if (e.from >= s.tubes.length ||
        e.to >= s.tubes.length ||
        e.from >= l.columns.length ||
        e.to >= l.columns.length ||
        e.from == e.to) {
      return null;
    }
    final k = e.allSandIds.length;
    final src = s.tubes[e.from];
    final dst = s.tubes[e.to];
    final rest = <int?>[
      for (final b in src.layers) s.isHidden(b.id) ? null : b.colorId,
    ];

    // Pour towards the target from the side the source is on, unless the
    // tilted tube would hang off the edge of the board there.
    final fromX = l.columns[e.from].center.dx;
    final toX = l.columns[e.to].center.dx;
    var dir = fromX <= toX ? 1 : -1;
    bool fits(int d) {
      final lipX = l.pourLip(e.to, d).dx;
      final reach = l.tubeHeight * 0.85;
      final extreme = d > 0 ? lipX - reach : lipX + reach;
      return extreme >= 0 && extreme <= l.boardSize.width;
    }

    if (!fits(dir) && fits(-dir)) dir = -dir;

    final geo = PourGeometry(l.tubeWidth, l.tubeHeight);
    double areaOf(double v) => PouringTube.sandArea(l, v);
    final v0 = (rest.length + k).toDouble();
    final v1 = rest.length.toDouble();
    final dist = (fromX - toX).abs() / l.unit;

    return PourPlan._(
      from: e.from,
      to: e.to,
      k: k,
      colorId: e.colorId,
      rest: rest,
      toBefore: dst.layers.length - k,
      dir: dir,
      startLip: l.homeLip(e.from, dir, lifted: e.fromLifted),
      pourLip: l.pourLip(e.to, dir),
      homeLip: l.homeLip(e.from, dir),
      thetaStart: geo.tiltAtLip(areaOf(v0)),
      thetaEnd: geo.tiltAtLip(areaOf(v1)),
      geo: geo,
      areaOf: areaOf,
      approachMs: (340 + dist * 22).clamp(340, 520).toDouble(),
      pourMs: (240 + 230.0 * k).clamp(300, 1300).toDouble(),
      returnMs: 380,
      arc: l.unit * 0.5,
    );
  }

  double _progress(double t) => t.clamp(0.0, 1.0);

  /// Fraction of the moving sand that has landed at animation progress [t].
  double poured(double t) {
    final ms = _progress(t) * totalMs;
    if (ms <= approachMs) return 0;
    if (ms >= approachMs + pourMs) return 1;
    return Curves.easeInOut.transform((ms - approachMs) / pourMs);
  }

  PourPose poseAt(double t, BoardLayout l) {
    final ms = _progress(t) * totalMs;
    if (ms < approachMs) {
      final q = ms / approachMs;
      final e = Curves.easeInOutCubic.transform(q);
      final lip = Offset.lerp(startLip, pourLip, e)!;
      return PourPose(
        lip: lip.translate(0, -math.sin(math.pi * e) * arc),
        theta: thetaStart * Curves.easeIn.transform(q),
        volume: _v0,
        poured: 0,
        stream: 0,
        raised: true,
      );
    }
    if (ms < approachMs + pourMs) {
      final q = (ms - approachMs) / pourMs;
      final e = Curves.easeInOut.transform(q);
      final volume = _v0 - k * e;
      final ramp = math.min(1.0, math.min(q / 0.08, (1 - q) / 0.1));
      return PourPose(
        lip: pourLip,
        theta: geo.tiltAtLip(areaOf(volume)),
        volume: volume,
        poured: e,
        stream: ramp.clamp(0.0, 1.0),
        raised: true,
      );
    }
    final r = (ms - approachMs - pourMs) / returnMs;
    final e = Curves.easeInOutCubic.transform(r.clamp(0.0, 1.0));
    final lip = Offset.lerp(pourLip, homeLip, e)!;
    return PourPose(
      lip: lip.translate(0, -math.sin(math.pi * e) * arc * 0.6),
      theta: thetaEnd * (1 - e),
      volume: _v1,
      poured: 1,
      stream: 0,
      raised: r < 0.7,
    );
  }
}
