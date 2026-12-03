import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

/// Semantic UI colors for the current theme (dark or light).
///
/// Implemented as a [ThemeExtension] so that [MaterialApp]'s theme animation
/// lerps every token: switching theme crossfades the whole game instead of
/// snapping. Brand colors that work on both themes (button gradients, sand,
/// success/danger) stay in [AppColors].
@immutable
class GameColors extends ThemeExtension<GameColors> {
  const GameColors({
    required this.background,
    required this.backgroundCenter,
    required this.backgroundEdge,
    required this.star,
    required this.panelTop,
    required this.panelBottom,
    required this.panelBorder,
    required this.panelGlow,
    required this.accent,
    required this.textPrimary,
    required this.textMuted,
    required this.gold,
    required this.track,
    required this.lockedTop,
    required this.lockedBottom,
    required this.lockedForeground,
    required this.titleShadow,
    required this.scrim,
  });

  final Color background;
  final Color backgroundCenter;
  final Color backgroundEdge;

  /// Base tint of the decorative stars painted on the background.
  final Color star;

  final Color panelTop;
  final Color panelBottom;
  final Color panelBorder;
  final Color panelGlow;

  /// Icons, section headers and other highlights on panels/background.
  final Color accent;

  /// Text drawn directly on the background or on panels.
  final Color textPrimary;
  final Color textMuted;

  /// Gold that stays legible as text on the current background.
  final Color gold;

  /// Inactive switch tracks and segmented-control backgrounds.
  final Color track;

  final Color lockedTop;
  final Color lockedBottom;
  final Color lockedForeground;
  final Color titleShadow;

  /// Barrier color behind popups.
  final Color scrim;

  static const dark = GameColors(
    background: AppColors.background,
    backgroundCenter: AppColors.backgroundCenter,
    backgroundEdge: AppColors.backgroundEdge,
    star: Colors.white,
    panelTop: AppColors.panel,
    panelBottom: AppColors.panelDark,
    panelBorder: AppColors.panelBorder,
    panelGlow: Color(0x40B7A6FF),
    accent: AppColors.lavender,
    textPrimary: Colors.white,
    textMuted: AppColors.textMuted,
    gold: AppColors.gold,
    track: Color(0xFF0E0930),
    lockedTop: Color(0xFF2E2756),
    lockedBottom: Color(0xFF1C1640),
    lockedForeground: Color(0x4DFFFFFF),
    titleShadow: AppColors.buttonBottom,
    scrim: Color(0x99000000),
  );

  static const light = GameColors(
    background: Color(0xFFEDE7FF),
    backgroundCenter: Color(0xFFFFFFFF),
    backgroundEdge: Color(0xFFD5CBF6),
    star: Color(0xFF7B61E8),
    panelTop: Color(0xFFFFFFFF),
    panelBottom: Color(0xFFF1ECFF),
    panelBorder: AppColors.lavender,
    panelGlow: Color(0x336A4BE0),
    accent: AppColors.buttonBottom,
    textPrimary: Color(0xFF231A57),
    textMuted: Color(0xFF5F5890),
    gold: Color(0xFFA86400),
    track: Color(0xFFE2DAFF),
    lockedTop: Color(0xFFDCD5F2),
    lockedBottom: Color(0xFFC8BFE8),
    lockedForeground: Color(0x995F5890),
    titleShadow: Color(0x55A48BFF),
    scrim: Color(0x66231A57),
  );

  @override
  GameColors copyWith() => this;

  @override
  GameColors lerp(GameColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return GameColors(
      background: l(background, other.background),
      backgroundCenter: l(backgroundCenter, other.backgroundCenter),
      backgroundEdge: l(backgroundEdge, other.backgroundEdge),
      star: l(star, other.star),
      panelTop: l(panelTop, other.panelTop),
      panelBottom: l(panelBottom, other.panelBottom),
      panelBorder: l(panelBorder, other.panelBorder),
      panelGlow: l(panelGlow, other.panelGlow),
      accent: l(accent, other.accent),
      textPrimary: l(textPrimary, other.textPrimary),
      textMuted: l(textMuted, other.textMuted),
      gold: l(gold, other.gold),
      track: l(track, other.track),
      lockedTop: l(lockedTop, other.lockedTop),
      lockedBottom: l(lockedBottom, other.lockedBottom),
      lockedForeground: l(lockedForeground, other.lockedForeground),
      titleShadow: l(titleShadow, other.titleShadow),
      scrim: l(scrim, other.scrim),
    );
  }
}

extension GameColorsContext on BuildContext {
  /// The active theme's [GameColors]. Falls back to dark when used outside
  /// the app theme (e.g. widget tests that pump a bare [MaterialApp]).
  GameColors get colors =>
      Theme.of(this).extension<GameColors>() ?? GameColors.dark;
}
