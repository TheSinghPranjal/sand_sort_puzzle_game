import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/animations/exit_ignore_pointer.dart';
import '../../../../shared/audio/audio_service.dart';
import '../../../../shared/widgets/game_popup.dart';
import '../../../../shared/widgets/glossy_button.dart';
import '../../../settings/presentation/how_to_play.dart';
import '../../../settings/presentation/language_picker.dart';
import '../../../settings/presentation/settings_controls.dart';
import '../../../settings/settings_repository.dart';

enum SettingsAction { resume, restart, exitHome }

Future<SettingsAction?> showSettingsPopup(
  BuildContext context, {
  required bool inGame,
}) => showGamePopup<SettingsAction>(
  context,
  dismissible: true,
  builder: (_) => SettingsPopup(inGame: inGame),
);

enum _Page { main, language, howToPlay }

/// Settings panel. Language and How to Play open as sub-pages inside the same
/// panel (slide + fade, with the panel smoothly resizing) instead of stacking
/// a second dialog on top.
class SettingsPopup extends ConsumerStatefulWidget {
  const SettingsPopup({super.key, required this.inGame});
  final bool inGame;

  @override
  ConsumerState<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends ConsumerState<SettingsPopup> {
  _Page _page = _Page.main;
  bool _forward = true;

  void _open(_Page p) {
    ref.read(audioServiceProvider).play(Sfx.tap);
    setState(() {
      _forward = p != _Page.main;
      _page = p;
    });
  }

  void _close(SettingsAction a) => Navigator.of(context).pop(a);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final title = switch (_page) {
      _Page.main => l.settingsTitle,
      _Page.language => l.languageTitle,
      _Page.howToPlay => l.howToPlayTitle,
    };
    final body = switch (_page) {
      _Page.main => _MainPage(
        inGame: widget.inGame,
        onOpen: _open,
        onClose: _close,
      ),
      _Page.language => LanguagePicker(
        selected: ref.watch(settingsProvider.select((s) => s.language)),
        onSelected: (lang) {
          final audio = ref.read(audioServiceProvider);
          audio.play(Sfx.select);
          audio.haptic(Haptic.light);
          ref.read(settingsProvider.notifier).setLanguage(lang);
        },
      ),
      _Page.howToPlay => HowToPlayView(onDone: () => _open(_Page.main)),
    };

    return PopScope(
      // System back on a sub-page returns to the main settings page.
      canPop: _page == _Page.main,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _open(_Page.main);
      },
      child: GamePanel(
        title: title,
        onBack: _page == _Page.main ? null : () => _open(_Page.main),
        onClose: () => _close(SettingsAction.resume),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [...previous, ?current],
            ),
            transitionBuilder: (child, anim) {
              final incoming = child.key == ValueKey(_page);
              final dx = (_forward == incoming) ? 0.12 : -0.12;
              return ExitIgnorePointer(
                animation: anim,
                child: FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween(
                      begin: Offset(dx, 0),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
              );
            },
            child: KeyedSubtree(key: ValueKey(_page), child: body),
          ),
        ),
      ),
    );
  }
}

class _MainPage extends ConsumerWidget {
  const _MainPage({
    required this.inGame,
    required this.onOpen,
    required this.onClose,
  });

  final bool inGame;
  final ValueChanged<_Page> onOpen;
  final ValueChanged<SettingsAction> onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final c = ref.read(settingsProvider.notifier);
    final audio = ref.read(audioServiceProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSectionHeader(l.sectionAudio),
        SettingsCard(
          children: [
            SettingsToggleRow(
              icon: s.soundEnabled
                  ? Icons.volume_up_rounded
                  : Icons.volume_off_rounded,
              label: l.soundEffects,
              value: s.soundEnabled,
              onChanged: (v) {
                c.setSound(v);
                if (v) audio.play(Sfx.tap);
              },
            ),
            SettingsToggleRow(
              icon: s.musicEnabled
                  ? Icons.music_note_rounded
                  : Icons.music_off_rounded,
              label: l.music,
              value: s.musicEnabled,
              onChanged: c.setMusic,
            ),
            SettingsToggleRow(
              icon: s.vibrationEnabled
                  ? Icons.vibration_rounded
                  : Icons.mobile_off_rounded,
              label: l.vibration,
              value: s.vibrationEnabled,
              onChanged: (v) {
                c.setVibration(v);
                if (v) audio.haptic(Haptic.medium);
              },
            ),
          ],
        ),
        SettingsSectionHeader(l.sectionAppearance),
        SlidingSegmentedControl<ThemeMode>(
          selected: s.themeMode,
          options: [
            SegmentOption(
              ThemeMode.light,
              Icons.light_mode_rounded,
              l.themeLight,
            ),
            SegmentOption(ThemeMode.dark, Icons.dark_mode_rounded, l.themeDark),
            SegmentOption(
              ThemeMode.system,
              Icons.brightness_auto_rounded,
              l.themeSystem,
            ),
          ],
          onChanged: (m) {
            if (m == s.themeMode) return;
            audio.play(Sfx.select);
            audio.haptic(Haptic.light);
            c.setThemeMode(m);
          },
        ),
        SettingsSectionHeader(l.sectionGeneral),
        SettingsCard(
          children: [
            SettingsNavRow(
              icon: Icons.translate_rounded,
              label: l.language,
              value: s.language.nativeName,
              onTap: () => onOpen(_Page.language),
            ),
            SettingsNavRow(
              icon: Icons.help_outline_rounded,
              label: l.howToPlay,
              onTap: () => onOpen(_Page.howToPlay),
            ),
          ],
        ),
        const SizedBox(height: 22),
        if (inGame) ...[
          PillButton(
            label: l.resume,
            icon: Icons.play_arrow_rounded,
            onTap: () => onClose(SettingsAction.resume),
          ),
          const SizedBox(height: 12),
          PillButton(
            label: l.restartLevelButton,
            icon: Icons.replay_rounded,
            colors: PillButton.purple,
            fontSize: 17,
            height: 48,
            onTap: () => onClose(SettingsAction.restart),
          ),
          const SizedBox(height: 12),
          PillButton(
            label: l.exitToHome,
            icon: Icons.home_rounded,
            colors: PillButton.red,
            fontSize: 17,
            height: 48,
            onTap: () => onClose(SettingsAction.exitHome),
          ),
        ] else
          PillButton(
            label: l.done,
            onTap: () => onClose(SettingsAction.resume),
          ),
      ],
    );
  }
}
