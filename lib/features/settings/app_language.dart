import 'dart:ui';

/// Languages the game ships translations for (see lib/l10n/*.arb).
///
/// [nativeName] is intentionally not translated: a language picker should
/// always show each language in its own script so players can find theirs.
enum AppLanguage {
  english('en', 'English', 'English'),
  hindi('hi', 'हिन्दी', 'Hindi'),
  spanish('es', 'Español', 'Spanish'),
  french('fr', 'Français', 'French'),
  german('de', 'Deutsch', 'German'),
  portuguese('pt', 'Português', 'Portuguese');

  const AppLanguage(this.code, this.nativeName, this.englishName);

  final String code;
  final String nativeName;
  final String englishName;

  static const fallback = AppLanguage.english;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) => AppLanguage.values.firstWhere(
    (l) => l.code == code,
    orElse: () => fallback,
  );
}
