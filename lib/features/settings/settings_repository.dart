import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../storage/local_storage_service.dart';
import 'app_language.dart';

class GameSettings {
  const GameSettings({
    this.soundEnabled = true,
    this.musicEnabled = true,
    this.vibrationEnabled = true,
    this.language = AppLanguage.fallback,
    this.themeMode = ThemeMode.dark,
  });

  final bool soundEnabled;
  final bool musicEnabled;
  final bool vibrationEnabled;
  final AppLanguage language;

  /// The game was designed dark-first, so dark is the default; players can
  /// switch to light or follow the system setting.
  final ThemeMode themeMode;

  GameSettings copyWith({
    bool? soundEnabled,
    bool? musicEnabled,
    bool? vibrationEnabled,
    AppLanguage? language,
    ThemeMode? themeMode,
  }) => GameSettings(
    soundEnabled: soundEnabled ?? this.soundEnabled,
    musicEnabled: musicEnabled ?? this.musicEnabled,
    vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
    language: language ?? this.language,
    themeMode: themeMode ?? this.themeMode,
  );

  Map<String, dynamic> toJson() => {
    'sound': soundEnabled,
    'music': musicEnabled,
    'vibration': vibrationEnabled,
    'language': language.code,
    'theme': themeMode.name,
  };

  factory GameSettings.fromJson(Map<String, dynamic> j) => GameSettings(
    soundEnabled: j['sound'] as bool? ?? true,
    musicEnabled: j['music'] as bool? ?? true,
    vibrationEnabled: j['vibration'] as bool? ?? true,
    language: AppLanguage.fromCode(j['language'] as String?),
    themeMode: ThemeMode.values.firstWhere(
      (m) => m.name == j['theme'],
      orElse: () => ThemeMode.dark,
    ),
  );
}

class SettingsRepository {
  SettingsRepository(this._storage);
  final LocalStorageService _storage;

  GameSettings load() {
    final j = _storage.readJson(LocalStorageService.settingsKey);
    return j == null ? const GameSettings() : GameSettings.fromJson(j);
  }

  Future<void> save(GameSettings s) =>
      _storage.writeJson(LocalStorageService.settingsKey, s.toJson());
}

final settingsRepositoryProvider = Provider(
  (ref) => SettingsRepository(ref.watch(localStorageProvider)),
);

class SettingsController extends Notifier<GameSettings> {
  @override
  GameSettings build() => ref.watch(settingsRepositoryProvider).load();

  void _set(GameSettings s) {
    state = s;
    ref.read(settingsRepositoryProvider).save(s);
  }

  void setSound(bool v) => _set(state.copyWith(soundEnabled: v));
  void setMusic(bool v) => _set(state.copyWith(musicEnabled: v));
  void setVibration(bool v) => _set(state.copyWith(vibrationEnabled: v));
  void setLanguage(AppLanguage v) => _set(state.copyWith(language: v));
  void setThemeMode(ThemeMode v) => _set(state.copyWith(themeMode: v));
}

final settingsProvider = NotifierProvider<SettingsController, GameSettings>(
  SettingsController.new,
);
