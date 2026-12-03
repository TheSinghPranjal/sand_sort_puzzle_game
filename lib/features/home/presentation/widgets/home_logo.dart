import 'package:flutter/material.dart';

import '../../../../app/game_colors.dart';
import '../../../../l10n/l10n.dart';
import '../../../game/presentation/widgets/sand_painter.dart';

/// Title art: three test tubes of layered sand and the game name.
class HomeLogo extends StatefulWidget {
  const HomeLogo({super.key});

  @override
  State<HomeLogo> createState() => _HomeLogoState();
}

class _HomeLogoState extends State<HomeLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const tubes = [
      [0, 1, 3],
      [3, 4, 4, 1],
      [2, 0, 5],
    ];
    const sand = 30.0;
    final colors = context.colors;
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final t = Curves.easeInOut.transform(_c.value);
            return SizedBox(
              height: 210,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < tubes.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.bottomCenter,
                        children: [
                          Transform.translate(
                            offset: Offset(
                              0,
                              i == 1
                                  ? -sand * 0.35 * t
                                  : sand * 0.2 * t * (i - 1),
                            ),
                            child: SandTube(
                              width: sand * 1.32,
                              height: sand * 4.6,
                              unit: sand,
                              layers: tubes[i],
                              selected: i == 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (r) => LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [colors.textPrimary, colors.accent],
          ).createShader(r),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                l.homeTitle,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  shadows: [Shadow(color: colors.titleShadow, blurRadius: 24)],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              l.homeSubtitle,
              style: TextStyle(
                color: colors.gold,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 6,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
