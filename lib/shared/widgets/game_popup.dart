import 'package:flutter/material.dart';

import '../../app/game_colors.dart';
import '../../l10n/l10n.dart';

/// Shows [child] in a dimmed modal with a pop (scale + fade) transition.
///
/// When the OS asks for reduced motion the popup only fades.
Future<T?> showGamePopup<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool dismissible = false,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: dismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: context.colors.scrim,
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (context, _, _) =>
        SafeArea(child: Center(child: builder(context))),
    transitionBuilder: (context, anim, _, child) {
      final fade = CurvedAnimation(
        parent: anim,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn,
      );
      final faded = FadeTransition(opacity: fade, child: child);
      if (MediaQuery.disableAnimationsOf(context)) return faded;
      final scale = CurvedAnimation(
        parent: anim,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return ScaleTransition(
        scale: Tween(begin: 0.86, end: 1.0).animate(scale),
        child: faded,
      );
    },
  );
}

/// Rounded panel with a title ribbon, themed for dark and light mode.
class GamePanel extends StatelessWidget {
  const GamePanel({
    super.key,
    required this.title,
    required this.child,
    this.onClose,
    this.onBack,
  });

  final String title;
  final Widget child;
  final VoidCallback? onClose;

  /// Shows a back arrow on the left (used by nested popups).
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final colors = context.colors;
    final l10n = context.l10n;
    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: width.clamp(0, 420) * 0.88,
        margin: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [colors.panelTop, colors.panelBottom],
          ),
          border: Border.all(color: colors.panelBorder, width: 2),
          boxShadow: [
            BoxShadow(color: colors.panelGlow, blurRadius: 30),
            const BoxShadow(
              color: Color(0x55000000),
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.textPrimary,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        shadows: [
                          Shadow(color: colors.titleShadow, blurRadius: 12),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Flexible(child: SingleChildScrollView(child: child)),
                ],
              ),
            ),
            if (onBack != null)
              Positioned(
                left: 6,
                top: 6,
                child: IconButton(
                  tooltip: l10n.back,
                  onPressed: onBack,
                  icon: Icon(Icons.arrow_back_rounded, color: colors.textMuted),
                ),
              ),
            if (onClose != null)
              Positioned(
                right: 6,
                top: 6,
                child: IconButton(
                  tooltip: l10n.close,
                  onPressed: onClose,
                  icon: Icon(Icons.close_rounded, color: colors.textMuted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
