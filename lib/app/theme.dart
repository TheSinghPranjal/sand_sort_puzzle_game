import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import 'game_colors.dart';

/// Duration/curve shared by theme switches so everything fades together.
const themeAnimationDuration = Duration(milliseconds: 450);
const themeAnimationCurve = Curves.easeInOutCubic;

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final colors = dark ? GameColors.dark : GameColors.light;
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.buttonBottom,
      brightness: brightness,
      surface: colors.panelBottom,
    ),
    scaffoldBackgroundColor: colors.background,
    extensions: [colors],
  );
  return base.copyWith(
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: dark ? AppColors.panel : colors.textPrimary,
      contentTextStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.accent),
  );
}
