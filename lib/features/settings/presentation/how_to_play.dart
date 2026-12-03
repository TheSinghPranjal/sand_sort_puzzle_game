import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/game_colors.dart';
import '../../../core/constants/app_colors.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/animations/exit_ignore_pointer.dart';
import '../../../shared/widgets/glossy_button.dart';
import '../../game/presentation/widgets/sand_painter.dart';
import 'settings_controls.dart';

/// Swipeable, illustrated rules walkthrough. Each step has a small looping
/// animation drawn with the real tube renderer so it matches the game.
class HowToPlayView extends StatefulWidget {
  const HowToPlayView({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<HowToPlayView> createState() => _HowToPlayViewState();
}

class _HowToPlayViewState extends State<HowToPlayView>
    with SingleTickerProviderStateMixin {
  static const _pageCount = 5;
  final _pages = PageController();
  late final AnimationController _loop;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _loop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect "reduce motion": keep illustrations still.
    if (MediaQuery.disableAnimationsOf(context)) {
      _loop.stop();
      _loop.value = 0.5;
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _pages.dispose();
    _loop.dispose();
    super.dispose();
  }

  void _go(int page) => _pages.animateToPage(
    page,
    duration: const Duration(milliseconds: 380),
    curve: Curves.easeOutCubic,
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final steps = [
      (l.htpGoalTitle, l.htpGoalBody, _GoalArt(_loop)),
      (l.htpPourTitle, l.htpPourBody, _PourArt(_loop)),
      (l.htpMatchTitle, l.htpMatchBody, const _MatchArt()),
      (l.htpPowerUpsTitle, l.htpPowerUpsBody, _PowerUpArt(_loop)),
      (l.htpStarsTitle, l.htpStarsBody, _StarsArt(_loop)),
    ];
    assert(steps.length == _pageCount);
    final last = _page == _pageCount - 1;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 300,
          child: PageView.builder(
            controller: _pages,
            itemCount: _pageCount,
            onPageChanged: (p) => setState(() => _page = p),
            itemBuilder: (context, i) {
              final (title, body, art) = steps[i];
              return Semantics(
                label: l.pageIndicator(i + 1, _pageCount),
                child: Column(
                  children: [
                    SizedBox(
                      height: 136,
                      // Scale down (never up) so long translated labels fit.
                      child: ExcludeSemantics(
                        child: FittedBox(fit: BoxFit.scaleDown, child: art),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.accent,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Scrolls if a translation or large font size needs it.
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          body,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colors.textMuted,
                            fontSize: 15,
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        _Dots(count: _pageCount, index: _page, onTap: _go),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AnimatedOpacity(
                opacity: _page == 0 ? 0 : 1,
                duration: settingsAnimDuration,
                child: IgnorePointer(
                  ignoring: _page == 0,
                  child: PillButton(
                    label: l.back.toUpperCase(),
                    colors: PillButton.purple,
                    height: 48,
                    fontSize: 16,
                    onTap: () => _go(_page - 1),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AnimatedSwitcher(
                duration: settingsAnimDuration,
                transitionBuilder: tapSafeFadeTransition,
                child: PillButton(
                  key: ValueKey(last),
                  label: (last ? l.gotIt : l.next).toUpperCase(),
                  height: 48,
                  fontSize: 16,
                  onTap: last ? widget.onDone : () => _go(_page + 1),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index, required this.onTap});
  final int count;
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < count; i++)
            GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
                child: AnimatedContainer(
                  duration: settingsAnimDuration,
                  curve: settingsAnimCurve,
                  width: i == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == index
                        ? colors.accent
                        : colors.textMuted.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Illustrations
// ---------------------------------------------------------------------------

const _unit = 20.0;

Widget _tube(List<int?> layers, {bool selected = false, Color? glow}) =>
    SandTube(
      width: _unit * 1.32,
      height: _unit * 4.6,
      unit: _unit,
      layers: layers,
      selected: selected,
      glowColor: glow,
    );

/// 0 -> 1 -> 0 eased wave for gentle looping motion.
double _wave(double t) =>
    Curves.easeInOut.transform(t < 0.5 ? t * 2 : (1 - t) * 2);

class _GoalArt extends AnimatedWidget {
  const _GoalArt(Animation<double> loop) : super(listenable: loop);

  @override
  Widget build(BuildContext context) {
    final t = (listenable as Animation<double>).value;
    final sorted = t > 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final (i, layers) in [
          (0, sorted ? [0, 0, 0, 0] : [0, 1, 0, 3]),
          (1, sorted ? [1, 1, 1, 1] : [3, 0, 1, 1]),
          (2, sorted ? [3, 3, 3, 3] : [1, 3, 3, 0]),
        ])
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              switchInCurve: Curves.easeOut,
              child: KeyedSubtree(
                key: ValueKey('$i$sorted'),
                child: _tube(
                  layers,
                  glow: sorted ? AppColors.sand(layers.first).highlight : null,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PourArt extends AnimatedWidget {
  const _PourArt(Animation<double> loop) : super(listenable: loop);

  @override
  Widget build(BuildContext context) {
    final t = (listenable as Animation<double>).value;
    final lift = _wave(t);
    final colors = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Transform.translate(
              offset: Offset(0, -lift * _unit * 0.9),
              child: _tube(const [2, 0, 0], selected: true),
            ),
            Positioned(
              bottom: -6,
              right: -14,
              child: Transform.scale(
                scale: 1 - lift * 0.12,
                child: Icon(
                  Icons.touch_app_rounded,
                  size: 34,
                  color: colors.textPrimary,
                  shadows: const [Shadow(color: Colors.black38, blurRadius: 6)],
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 40),
          child: Opacity(
            opacity: 0.4 + 0.6 * lift,
            child: Icon(
              Icons.arrow_forward_rounded,
              size: 32,
              color: colors.accent,
            ),
          ),
        ),
        _tube(const [1, 0]),
      ],
    );
  }
}

class _MatchArt extends StatelessWidget {
  const _MatchArt();

  @override
  Widget build(BuildContext context) {
    Widget badge(bool ok) => Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ok ? AppColors.success : AppColors.danger,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Icon(
        ok ? Icons.check_rounded : Icons.close_rounded,
        color: Colors.white,
        size: 17,
      ),
    );
    Widget target(List<int> layers, bool ok) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [badge(ok), const SizedBox(height: 6), _tube(layers)],
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 12, bottom: 18),
          child: _tube(const [1, 0], selected: true),
        ),
        target(const [2, 0], true),
        target(const [], true),
        target(const [0, 1], false),
      ],
    );
  }
}

class _PowerUpArt extends AnimatedWidget {
  const _PowerUpArt(Animation<double> loop) : super(listenable: loop);

  @override
  Widget build(BuildContext context) {
    final t = (listenable as Animation<double>).value;
    final l = context.l10n;
    final items = [
      (Icons.undo_rounded, l.undo),
      (Icons.shuffle_rounded, l.shuffle),
      (Icons.add_rounded, l.addTube),
    ];
    return IgnorePointer(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Transform.scale(
                // Each button pulses in turn.
                scale:
                    1 +
                    0.1 *
                        math.max(
                          0,
                          math.sin((t * 3 - i).clamp(0.0, 1.0) * math.pi),
                        ),
                child: GlossyIconButton(
                  icon: items[i].$1,
                  label: items[i].$2,
                  size: 54,
                  badge: 3 - i,
                  onTap: () {},
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StarsArt extends AnimatedWidget {
  const _StarsArt(Animation<double> loop) : super(listenable: loop);

  @override
  Widget build(BuildContext context) {
    final t = (listenable as Animation<double>).value;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _tube(const [null, null, 4]),
        const SizedBox(width: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < 3; i++)
              Padding(
                padding: EdgeInsets.only(bottom: i == 1 ? 14 : 0),
                child: Transform.scale(
                  scale: 0.85 + 0.15 * _wave((t + i * 0.15) % 1),
                  child: Icon(
                    Icons.star_rounded,
                    size: i == 1 ? 52 : 42,
                    color: AppColors.gold,
                    shadows: const [
                      Shadow(color: Color(0x99FFB300), blurRadius: 14),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Icon(Icons.timer_rounded, size: 30, color: context.colors.gold),
      ],
    );
  }
}
