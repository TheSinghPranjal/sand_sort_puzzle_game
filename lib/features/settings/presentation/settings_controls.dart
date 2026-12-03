import 'package:flutter/material.dart';

import '../../../app/game_colors.dart';
import '../../../core/constants/app_colors.dart';

/// Shared building blocks for the settings popup.

const settingsAnimDuration = Duration(milliseconds: 260);
const settingsAnimCurve = Curves.easeOutCubic;

class SettingsSectionHeader extends StatelessWidget {
  const SettingsSectionHeader(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 14, 4, 8),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            text,
            style: TextStyle(
              color: context.colors.accent,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded group that holds a few related rows.
class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: colors.track.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.panelBorder.withValues(alpha: 0.25)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 52,
                  color: colors.panelBorder.withValues(alpha: 0.18),
                ),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

TextStyle _rowLabel(GameColors c) =>
    TextStyle(color: c.textPrimary, fontSize: 16, fontWeight: FontWeight.w700);

/// A full-width row with a switch. The whole row is tappable and reads as a
/// single toggle to screen readers.
class SettingsToggleRow extends StatelessWidget {
  const SettingsToggleRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return MergeSemantics(
      child: InkWell(
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 8, 6),
          child: Row(
            children: [
              AnimatedSwitcher(
                duration: settingsAnimDuration,
                transitionBuilder: (child, a) =>
                    ScaleTransition(scale: a, child: child),
                child: Icon(
                  icon,
                  key: ValueKey(value),
                  color: value ? colors.accent : colors.textMuted,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text(label, style: _rowLabel(colors))),
              Switch(
                value: value,
                onChanged: onChanged,
                activeThumbColor: Colors.white,
                activeTrackColor: AppColors.success,
                inactiveThumbColor: colors.textMuted,
                inactiveTrackColor: colors.track,
                trackOutlineColor: WidgetStatePropertyAll(
                  colors.panelBorder.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A row that opens a sub-page, with an optional current value.
class SettingsNavRow extends StatelessWidget {
  const SettingsNavRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.value,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 10, 14),
          child: Row(
            children: [
              Icon(icon, color: colors.accent),
              const SizedBox(width: 14),
              Expanded(child: Text(label, style: _rowLabel(colors))),
              if (value != null)
                Flexible(
                  child: AnimatedSwitcher(
                    duration: settingsAnimDuration,
                    child: Text(
                      value!,
                      key: ValueKey(value),
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.textMuted,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              Icon(Icons.chevron_right_rounded, color: colors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

class SegmentOption<T> {
  const SegmentOption(this.value, this.icon, this.label);
  final T value;
  final IconData icon;
  final String label;
}

/// Segmented control with a sliding, animated selection pill.
class SlidingSegmentedControl<T> extends StatelessWidget {
  const SlidingSegmentedControl({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<SegmentOption<T>> options;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final index = options.indexWhere((o) => o.value == selected);
    final n = options.length;
    return Container(
      height: 64,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.track,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.panelBorder.withValues(alpha: 0.25)),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: settingsAnimDuration,
            curve: settingsAnimCurve,
            alignment: Alignment(n == 1 ? 0 : -1 + 2 * index / (n - 1), 0),
            child: FractionallySizedBox(
              widthFactor: 1 / n,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.buttonTop, AppColors.buttonBottom],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.buttonBottom.withValues(alpha: 0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (var i = 0; i < n; i++)
                Expanded(
                  child: _Segment(
                    option: options[i],
                    selected: i == index,
                    onTap: () => onChanged(options[i].value),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Segment<T> extends StatelessWidget {
  const _Segment({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final SegmentOption<T> option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: option.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: selected ? Colors.white : colors.textMuted),
          duration: settingsAnimDuration,
          curve: settingsAnimCurve,
          builder: (context, fg, _) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(option.icon, size: 20, color: fg),
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    option.label,
                    maxLines: 1,
                    style: TextStyle(
                      color: fg,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
