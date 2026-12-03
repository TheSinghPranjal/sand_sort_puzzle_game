import 'package:flutter/material.dart';

import '../../../app/game_colors.dart';
import '../../../core/constants/app_colors.dart';
import '../app_language.dart';
import 'settings_controls.dart';

/// List of languages, each shown in its own script, with an animated check on
/// the current one. Selection applies immediately.
class LanguagePicker extends StatelessWidget {
  const LanguagePicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SettingsCard(
      children: [
        for (final lang in AppLanguage.values)
          Semantics(
            button: true,
            selected: lang == selected,
            inMutuallyExclusiveGroup: true,
            child: InkWell(
              onTap: () => onSelected(lang),
              child: AnimatedContainer(
                duration: settingsAnimDuration,
                curve: settingsAnimCurve,
                color: lang == selected
                    ? colors.accent.withValues(alpha: 0.14)
                    : Colors.transparent,
                padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lang.nativeName,
                            // Picker items are always in their own language.
                            locale: lang.locale,
                            style: TextStyle(
                              color: colors.textPrimary,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (lang.nativeName != lang.englishName)
                            Text(
                              lang.englishName,
                              style: TextStyle(
                                color: colors.textMuted,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: settingsAnimDuration,
                      switchInCurve: Curves.easeOutBack,
                      transitionBuilder: (child, a) =>
                          ScaleTransition(scale: a, child: child),
                      child: lang == selected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              key: ValueKey('on'),
                              color: AppColors.success,
                              size: 26,
                            )
                          : Icon(
                              Icons.circle_outlined,
                              key: const ValueKey('off'),
                              color: colors.textMuted.withValues(alpha: 0.5),
                              size: 26,
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
