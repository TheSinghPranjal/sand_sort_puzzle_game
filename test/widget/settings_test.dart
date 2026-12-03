import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sand_sort_puzzle_game/app/app.dart';
import 'package:sand_sort_puzzle_game/app/game_colors.dart';
import 'package:sand_sort_puzzle_game/features/game/domain/models/game_progress.dart';
import 'package:sand_sort_puzzle_game/features/settings/app_language.dart';
import 'package:sand_sort_puzzle_game/features/settings/settings_repository.dart';
import 'package:sand_sort_puzzle_game/l10n/app_localizations.dart';
import 'package:sand_sort_puzzle_game/storage/local_storage_service.dart';

import '../helpers/test_helpers.dart';

Map<String, Object> _prefs({Map<String, Object>? settings}) => {
  LocalStorageService.progressKey: jsonEncode(
    GameProgress(
      highestUnlockedLevel: 1,
      tutorialsCompleted: {'basicMove', 'sameColor', 'powerUps'},
    ).toJson(),
  ),
  if (settings != null) LocalStorageService.settingsKey: jsonEncode(settings),
};

Future<ProviderContainer> _pumpApp(
  WidgetTester tester, {
  Map<String, Object>? settings,
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final container = ProviderContainer(
    overrides: await testOverrides(prefs: _prefs(settings: settings)),
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const SandSortApp()),
  );
  await tester.pump(const Duration(milliseconds: 500));
  return container;
}

/// The home logo animates forever, so pumpAndSettle never returns; pump a
/// fixed window long enough for popups and theme crossfades instead.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 16; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _openSettings(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Settings'));
  await _settle(tester);
}

void main() {
  group('GameSettings', () {
    test('defaults to English and dark theme', () {
      const s = GameSettings();
      expect(s.language, AppLanguage.english);
      expect(s.themeMode, ThemeMode.dark);
    });

    test('older saves without language/theme load with defaults', () {
      final s = GameSettings.fromJson({'sound': false});
      expect(s.soundEnabled, isFalse);
      expect(s.language, AppLanguage.english);
      expect(s.themeMode, ThemeMode.dark);
    });

    test('unknown values fall back safely', () {
      final s = GameSettings.fromJson({'language': 'xx', 'theme': 'neon'});
      expect(s.language, AppLanguage.english);
      expect(s.themeMode, ThemeMode.dark);
    });

    test('round-trips through JSON', () {
      const s = GameSettings(
        language: AppLanguage.hindi,
        themeMode: ThemeMode.light,
        musicEnabled: false,
      );
      final back = GameSettings.fromJson(s.toJson());
      expect(back.language, AppLanguage.hindi);
      expect(back.themeMode, ThemeMode.light);
      expect(back.musicEnabled, isFalse);
    });
  });

  testWidgets('app starts in English by default', (tester) async {
    await _pumpApp(tester);
    expect(find.text('LEVELS'), findsOneWidget);
  });

  testWidgets('changing language updates the UI and persists', (tester) async {
    final c = await _pumpApp(tester);
    await _openSettings(tester);
    expect(find.text('SETTINGS'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);

    await tester.tap(find.text('Language'));
    await _settle(tester);
    expect(find.text('LANGUAGE'), findsOneWidget);

    await tester.tap(find.text('हिन्दी'));
    await _settle(tester);
    expect(c.read(settingsProvider).language, AppLanguage.hindi);
    expect(
      c
          .read(localStorageProvider)
          .readJson(LocalStorageService.settingsKey)!['language'],
      'hi',
    );
    // The picker itself is now in Hindi.
    expect(find.text('भाषा'), findsOneWidget);

    // Back to the main settings page, then close: home is in Hindi.
    await tester.tap(find.byTooltip('वापस'));
    await _settle(tester);
    expect(find.text('सेटिंग्स'), findsOneWidget);
    await tester.tap(find.byTooltip('बंद करें'));
    await _settle(tester);
    expect(find.text('लेवल'), findsOneWidget);
  });

  testWidgets('theme selector switches between dark, light and system', (
    tester,
  ) async {
    final c = await _pumpApp(tester);
    BuildContext ctx() => tester.element(find.text('LEVELS'));
    expect(Theme.of(ctx()).brightness, Brightness.dark);

    await _openSettings(tester);
    await tester.tap(find.text('Light'));
    await _settle(tester);
    expect(c.read(settingsProvider).themeMode, ThemeMode.light);
    expect(Theme.of(ctx()).brightness, Brightness.light);
    expect(ctx().colors.background, GameColors.light.background);
    expect(
      c
          .read(localStorageProvider)
          .readJson(LocalStorageService.settingsKey)!['theme'],
      'light',
    );

    await tester.tap(find.text('System'));
    await _settle(tester);
    expect(c.read(settingsProvider).themeMode, ThemeMode.system);
  });

  testWidgets('saved light theme and language are restored on launch', (
    tester,
  ) async {
    await _pumpApp(tester, settings: {'language': 'es', 'theme': 'light'});
    expect(find.text('NIVELES'), findsOneWidget);
    final ctx = tester.element(find.text('NIVELES'));
    expect(Theme.of(ctx).brightness, Brightness.light);
  });

  testWidgets('audio toggles flip from the whole row', (tester) async {
    final c = await _pumpApp(tester);
    await _openSettings(tester);
    await tester.tap(find.text('Music'));
    await _settle(tester);
    expect(c.read(settingsProvider).musicEnabled, isFalse);
    await tester.tap(find.text('Vibration'));
    await _settle(tester);
    expect(c.read(settingsProvider).vibrationEnabled, isFalse);
  });

  testWidgets('how to play walks through every step', (tester) async {
    await _pumpApp(tester);
    await _openSettings(tester);
    await tester.tap(find.text('How to Play'));
    await _settle(tester);
    expect(find.text('HOW TO PLAY'), findsOneWidget);
    expect(find.text('Sort the sand'), findsOneWidget);

    for (final title in [
      'Tap to pour',
      'Match colors',
      'Use power-ups',
      'Earn stars',
    ]) {
      await tester.tap(find.text('NEXT'));
      await _settle(tester);
      expect(find.text(title), findsOneWidget);
    }

    await tester.tap(find.text('GOT IT!'));
    await _settle(tester);
    expect(find.text('SETTINGS'), findsOneWidget);
  });

  // Long translations are the usual source of layout bugs: render every page
  // in every language (overflows fail widget tests).
  for (final lang in AppLanguage.values) {
    testWidgets('${lang.englishName}: settings and how to play fit', (
      tester,
    ) async {
      final l = lookupAppLocalizations(lang.locale);
      await _pumpApp(tester, settings: {'language': lang.code});
      expect(find.text(l.homeLevels), findsOneWidget);

      await tester.tap(find.bySemanticsLabel(l.settings));
      await _settle(tester);
      expect(find.text(l.settingsTitle), findsOneWidget);

      await tester.tap(find.text(l.language));
      await _settle(tester);
      expect(find.text(l.languageTitle), findsOneWidget);
      await tester.tap(find.byTooltip(l.back));
      await _settle(tester);

      await tester.tap(find.text(l.howToPlay));
      await _settle(tester);
      for (var i = 0; i < 4; i++) {
        await tester.tap(find.text(l.next.toUpperCase()));
        await _settle(tester);
      }
      expect(find.text(l.gotIt.toUpperCase()), findsOneWidget);
    });
  }
}
