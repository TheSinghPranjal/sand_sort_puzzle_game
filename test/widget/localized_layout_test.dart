import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sand_sort_puzzle_game/app/app.dart';
import 'package:sand_sort_puzzle_game/app/router.dart';
import 'package:sand_sort_puzzle_game/features/game/domain/models/game_progress.dart';
import 'package:sand_sort_puzzle_game/features/settings/app_language.dart';
import 'package:sand_sort_puzzle_game/l10n/app_localizations.dart';
import 'package:sand_sort_puzzle_game/storage/local_storage_service.dart';

import '../helpers/test_helpers.dart';

/// Renders the home and game screens in every language (light theme, phone width) so
/// long translations that overflow fail fast.
void main() {
  for (final lang in AppLanguage.values) {
    testWidgets('${lang.englishName}: home and game screens fit', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final l = lookupAppLocalizations(lang.locale);
      final container = ProviderContainer(
        overrides: await testOverrides(
          prefs: {
            LocalStorageService.progressKey: jsonEncode(
              GameProgress(
                highestUnlockedLevel: 45,
                tutorialsCompleted: {'basicMove', 'sameColor', 'powerUps'},
              ).toJson(),
            ),
            LocalStorageService.settingsKey: jsonEncode({
              'language': lang.code,
              'theme': 'light',
            }),
          },
        ),
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const SandSortApp(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text(l.homeLevels), findsOneWidget);

      // Level 41 introduces move targets: the longest header text.
      container.read(routerProvider).go('/game/41');
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text(l.levelLabel(41)), findsOneWidget);
      expect(find.text(l.undo), findsOneWidget);
    });
  }
}
