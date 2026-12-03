import 'package:sand_sort_puzzle_game/features/game/domain/models/sand.dart';
import 'package:sand_sort_puzzle_game/features/game/domain/models/tube.dart';
import 'package:sand_sort_puzzle_game/features/game/presentation/widgets/board_layout.dart';
import 'package:sand_sort_puzzle_game/features/game/presentation/widgets/pour_geometry.dart';
import 'package:sand_sort_puzzle_game/features/game/presentation/widgets/sand_painter.dart';
import 'package:sand_sort_puzzle_game/features/game/presentation/widgets/tube_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('sand tube renders glass and sand', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SandTube(width: 40, height: 150, unit: 30, layers: [0, 1, 1]),
        ),
      ),
    );
    expect(find.byType(SandTube), findsOneWidget);
    expect(tester.getSize(find.byType(SandTube)), const Size(40, 150));
  });

  testWidgets('TubeView lifts the whole tube when selected', (tester) async {
    final layout = BoardLayout.compute(const Size(360, 500), 4, 4);
    final tube = Tube(
      id: 0,
      capacity: 4,
      layers: const [Sand(id: 1, colorId: 0), Sand(id: 2, colorId: 1)],
    );
    var taps = 0;
    Widget build(bool selected) => Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: SizedBox.fromSize(
          size: layout.columns.first.size,
          child: TubeView(
            tube: tube,
            layout: layout,
            selected: selected,
            onTap: () => taps++,
          ),
        ),
      ),
    );
    await tester.pumpWidget(build(false));
    final restingY = tester.getTopLeft(find.byType(CustomPaint).first).dy;
    await tester.pumpWidget(build(true));
    await tester.pump(const Duration(milliseconds: 300));
    final liftedY = tester.getTopLeft(find.byType(CustomPaint).first).dy;
    expect(liftedY, lessThan(restingY - layout.liftOffset * 0.9));
    await tester.tap(find.byType(TubeView));
    expect(taps, 1);
  });

  group('pour geometry', () {
    const geo = PourGeometry(40, 150);
    test('surface stays level: more tilt needed as sand drains', () {
      final full = geo.tiltAtLip(40 * 130);
      final half = geo.tiltAtLip(40 * 65);
      final low = geo.tiltAtLip(40 * 15);
      expect(full, lessThan(half));
      expect(half, lessThan(low));
      expect(low, lessThanOrEqualTo(PourGeometry.maxTilt));
    });
    test('surface area matches the sand amount', () {
      const a = 40 * 70.0;
      final s = geo.surfaceOffset(0.6, a);
      expect(geo.area(0.6, s), closeTo(a, a * 0.02));
    });
  });

  group('responsive layout', () {
    const sizes = {
      '9:16 phone': Size(360, 520),
      '9:19.5 phone': Size(390, 640),
      '9:21 phone': Size(360, 660),
      'small phone': Size(320, 380),
      'tablet': Size(800, 900),
      'landscape': Size(780, 260),
    };
    for (final e in sizes.entries) {
      test('fits all tube counts on ${e.key}', () {
        for (var n = 2; n <= 14; n++) {
          final l = BoardLayout.compute(e.value, n, 4);
          expect(l.columns.length, n);
          for (final c in l.columns) {
            expect(c.left, greaterThanOrEqualTo(-0.01), reason: '$n tubes');
            expect(
              c.right,
              lessThanOrEqualTo(e.value.width + 0.01),
              reason: '$n tubes',
            );
            expect(c.top, greaterThanOrEqualTo(-0.01));
            expect(c.bottom, lessThanOrEqualTo(e.value.height + 0.01));
          }
          for (var i = 0; i < n; i++) {
            for (var j = i + 1; j < n; j++) {
              expect(
                l.columns[i].overlaps(l.columns[j]),
                isFalse,
                reason: '$n tubes: $i/$j',
              );
            }
          }
          // Layers stay inside their tube and never overlap each other.
          final tube = l.tubeRectInColumn;
          final top = l.slotCenterInColumn(3);
          final bottom = l.slotCenterInColumn(0);
          expect(top.dy - l.unit / 2, greaterThan(tube.top));
          expect(bottom.dy + l.unit / 2, lessThan(tube.bottom));
          expect(l.sandSpacing, greaterThanOrEqualTo(l.unit));
          expect(
            l.unit,
            greaterThan(12),
            reason: 'layers too small for $n tubes',
          );
        }
      });
    }

    test('uses multiple balanced rows for large boards on phones', () {
      final l = BoardLayout.compute(const Size(360, 560), 12, 4);
      expect(l.rows, greaterThan(1));
    });
  });
}
