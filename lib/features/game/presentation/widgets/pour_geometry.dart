import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

/// Physics-ish geometry for a test tube being tilted to pour.
///
/// Everything is expressed in the tube's own pixel frame: x in [0, w] across
/// the tube, y in [0, h] from the mouth (0) down to the bottom (h), for a tube
/// that pours over its top-RIGHT corner (the "lip") when rotated clockwise by
/// theta. Pouring to the left is the same thing mirrored (see [halfPlane]).
///
/// Sand keeps a level surface in the world, so in the tube's frame it fills
/// the half-plane `x*sin(theta) + y*cos(theta) >= s`. Given how much sand is
/// left we can solve for the surface offset [s] - and for the tilt at which the
/// surface just touches the lip, which is exactly when sand starts to spill.
class PourGeometry {
  const PourGeometry(this.w, this.h);

  final double w;
  final double h;

  /// Never tilt past this (the tube is nearly horizontal by then).
  static const maxTilt = 1.5;

  static const _samples = 48;

  /// Area of the tube rectangle inside `x sin + y cos >= s`.
  double area(double theta, double s) {
    final sn = math.sin(theta);
    final cs = math.cos(theta);
    var a = 0.0;
    for (var i = 0; i < _samples; i++) {
      final x = (i + 0.5) / _samples * w;
      final y0 = ((s - x * sn) / cs).clamp(0.0, h);
      a += h - y0;
    }
    return a * w / _samples;
  }

  /// Surface offset for a tube tilted by [theta] that holds [sandArea].
  double surfaceOffset(double theta, double sandArea) {
    var lo = 0.0;
    var hi = w * math.sin(theta) + h * math.cos(theta);
    for (var i = 0; i < 28; i++) {
      final mid = (lo + hi) / 2;
      if (area(theta, mid) > sandArea) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return (lo + hi) / 2;
  }

  /// Tilt at which the surface passes exactly through the lip while the tube
  /// holds [sandArea]: the moment sand starts to pour (and, as the amount
  /// shrinks, the tilt that keeps it pouring).
  double tiltAtLip(double sandArea) {
    if (sandArea >= w * h) return 0;
    double lipArea(double th) => area(th, w * math.sin(th));
    if (lipArea(maxTilt) >= sandArea) return maxTilt;
    var lo = 0.0;
    var hi = maxTilt;
    for (var i = 0; i < 24; i++) {
      final mid = (lo + hi) / 2;
      if (lipArea(mid) > sandArea) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return (lo + hi) / 2;
  }

  /// The sand-filled half-plane as a (huge) polygon, in the tube's frame.
  /// With [mirror] the tube pours over its top-LEFT corner instead.
  Path halfPlane(double theta, double s, {bool mirror = false}) {
    final n = Offset(math.sin(theta), math.cos(theta));
    final t = Offset(math.cos(theta), -math.sin(theta));
    final big = 4 * (w + h);
    final path = Path()
      ..moveTo(n.dx * s + t.dx * big, n.dy * s + t.dy * big)
      ..lineTo(n.dx * s - t.dx * big, n.dy * s - t.dy * big)
      ..lineTo(n.dx * (s + big) - t.dx * big, n.dy * (s + big) - t.dy * big)
      ..lineTo(n.dx * (s + big) + t.dx * big, n.dy * (s + big) + t.dy * big)
      ..close();
    if (!mirror) return path;
    final m = Float64List(16)
      ..[0] = -1
      ..[5] = 1
      ..[10] = 1
      ..[12] = w
      ..[15] = 1;
    return path.transform(m);
  }
}
