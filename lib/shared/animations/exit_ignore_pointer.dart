import 'package:flutter/widgets.dart';

/// Blocks taps on a child while its [animation] runs in reverse.
///
/// [AnimatedSwitcher] keeps the outgoing child on screen while it fades out;
/// without this, a quick second tap could hit a button that is already
/// leaving (e.g. a stale "Next").
class ExitIgnorePointer extends AnimatedWidget {
  const ExitIgnorePointer({
    super.key,
    required Animation<double> animation,
    required this.child,
  }) : super(listenable: animation);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final status = (listenable as Animation<double>).status;
    return IgnorePointer(
      ignoring:
          status == AnimationStatus.reverse ||
          status == AnimationStatus.dismissed,
      child: child,
    );
  }
}

/// Fade transition for [AnimatedSwitcher] that ignores taps on the outgoing
/// child.
Widget tapSafeFadeTransition(Widget child, Animation<double> animation) =>
    ExitIgnorePointer(
      animation: animation,
      child: FadeTransition(opacity: animation, child: child),
    );
