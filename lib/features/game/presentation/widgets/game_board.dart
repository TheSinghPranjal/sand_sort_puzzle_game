import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/game_state.dart';
import '../../domain/services/game_rules_service.dart';
import '../controllers/game_controller.dart';
import 'board_layout.dart';
import 'pouring_tube.dart';
import 'pour_plan.dart';
import 'tube_view.dart';
import 'tutorial_overlay.dart';

/// Lays out the test tubes responsively and plays board animations (a tube
/// flying over its target and pouring sand into it) driven by
/// [GameState.events]. The model is already final when an event arrives, so
/// interrupting or skipping an animation can never corrupt game state.
class GameBoard extends ConsumerStatefulWidget {
  const GameBoard({super.key});

  @override
  ConsumerState<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends ConsumerState<GameBoard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flightCtrl;

  /// Ticks only to repaint; never fires, so idle tubes do not rebuild.
  static final _idle = ValueNotifier<double>(0);

  SandPouredEvent? _flight;
  PourPlan? _plan;
  int _handledSeq = 0;
  int _popSeq = 0;
  int? _enteringTubeId;
  final _shakeSeqs = <int, int>{};
  final _celebrateSeqs = <int, int>{};
  final _pendingCelebrations = <int, int>{};
  BoardLayout? _layout;

  GameController get _controller => ref.read(gameControllerProvider.notifier);

  @override
  void initState() {
    super.initState();
    _flightCtrl = AnimationController(vsync: this)
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) _finishFlight();
      });
    final s = ref.read(gameControllerProvider);
    if (s != null) {
      _handledSeq = s.lastEvent?.seq ?? 0;
      final reset = s.events.whereType<BoardResetEvent>().lastOrNull;
      _popSeq = reset?.seq ?? 0;
      if (s.isAnimating) {
        // A flight was in progress when this board was (re)built: settle it.
        final last = s.events.whereType<SandPouredEvent>().lastOrNull;
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _controller.onAnimationComplete(last?.seq ?? -1),
        );
      }
    }
  }

  @override
  void dispose() {
    _flightCtrl.dispose();
    super.dispose();
  }

  void _onEvents(List<BoardEvent> events) {
    final fresh = events.where((e) => e.seq > _handledSeq).toList();
    if (fresh.isEmpty) return;
    _handledSeq = fresh.last.seq;
    {
      for (final e in fresh) {
        switch (e) {
          case SandPouredEvent():
            _startFlight(e);
          case InvalidMoveEvent(:final tubeIndex):
            _shakeSeqs[tubeIndex] = e.seq;
          case ShuffledEvent():
          case BoardResetEvent():
            _finishFlight(notify: false);
            _popSeq = e.seq;
          case TubeAddedEvent(:final tubeId):
            _enteringTubeId = tubeId;
          case TubeCompletedEvent(:final tubeIndex):
            if (_flight != null) {
              _pendingCelebrations[tubeIndex] = e.seq;
            } else {
              _celebrateSeqs[tubeIndex] = e.seq;
            }
        }
      }
    }
    if (mounted) setState(() {});
  }

  void _startFlight(SandPouredEvent e) {
    if (_flight != null) _finishFlight();
    final s = ref.read(gameControllerProvider);
    final l = _layout;
    final plan = (s == null || l == null) ? null : PourPlan.build(e, s, l);
    _flight = e;
    _plan = plan;
    // Without a usable layout there is nothing to animate: settle at once.
    _flightCtrl.duration = Duration(milliseconds: plan?.totalMs ?? 1);
    _flightCtrl.forward(from: 0);
  }

  void _finishFlight({bool notify = true}) {
    final f = _flight;
    if (f == null) return;
    _flight = null;
    _plan = null;
    _flightCtrl.stop();
    if (mounted) {
      setState(() {
        _celebrateSeqs.addAll(_pendingCelebrations);
        _pendingCelebrations.clear();
      });
    }
    if (notify) _controller.onAnimationComplete(f.seq);
  }

  void _onTubeTap(int index) {
    // Fast players: land the current sand instantly, then handle the tap.
    if (_flight != null) _finishFlight();
    _controller.tapTube(index);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<List<BoardEvent>?>(
      gameControllerProvider.select((s) => s?.events),
      (_, next) {
        if (next != null) _onEvents(next);
      },
    );
    final s = ref.watch(gameControllerProvider);
    if (s == null) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        final l = BoardLayout.compute(
          size,
          s.tubes.length,
          s.level.tubeCapacity,
        );
        _layout = l;
        const rules = GameRulesService();
        final plan = _plan;
        final children = <Widget>[];
        for (var i = 0; i < s.tubes.length; i++) {
          final tube = s.tubes[i];
          final landing = plan != null && _flight != null && plan.to == i;
          final pouring = plan != null && _flight != null && plan.from == i;
          final complete =
              !landing && tube.isFull && rules.isTubeComplete(s.tubes, i);
          children.add(
            AnimatedPositioned(
              key: ValueKey('tube-${tube.id}'),
              duration: const Duration(milliseconds: 380),
              curve: Curves.easeOutCubic,
              left: l.columns[i].left,
              top: l.columns[i].top,
              width: l.columns[i].width,
              height: l.columns[i].height,
              // The pouring tube is drawn by the overlay while it is away.
              child: Opacity(
                opacity: pouring ? 0 : 1,
                child: AnimatedBuilder(
                  animation: landing ? _flightCtrl : _idle,
                  builder: (context, _) => TubeView(
                    tube: tube,
                    layout: l,
                    selected: s.selectedTubeIndex == i,
                    incomingCount: landing ? plan.k : 0,
                    incomingProgress: landing
                        ? plan.poured(_flightCtrl.value)
                        : 1,
                    shakeSeq: _shakeSeqs[i] ?? 0,
                    popSeq: _popSeq,
                    celebrateSeq: _celebrateSeqs[i] ?? 0,
                    animateEntrance: tube.id == _enteringTubeId,
                    completeColorId: complete ? tube.topColor : null,
                    hiddenIds: s.level.mystery
                        ? {
                            for (final b in tube.layers)
                              if (s.isHidden(b.id)) b.id,
                          }
                        : const {},
                    onTap: () => _onTubeTap(i),
                  ),
                ),
              ),
            ),
          );
        }
        if (_flight != null && plan != null) {
          children.add(
            AnimatedBuilder(
              animation: _flightCtrl,
              builder: (context, _) {
                final pose = plan.poseAt(_flightCtrl.value, l);
                final spacing = l.sandSpacing;
                final toRect = l.tubeRect(plan.to);
                final surfaceY =
                    toRect.bottom -
                    l.unit * BoardLayout.bottomPadUnits -
                    (plan.toBefore + plan.k * pose.poured) * spacing;
                final streamW = l.tubeWidth * 0.2 * pose.stream;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Positioned children need a bounded stack: fill the board.
                    const Positioned.fill(child: SizedBox.shrink()),
                    if (pose.stream > 0)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: CustomPaint(
                            painter: SandStreamPainter(
                              from: Offset(
                                pose.lip.dx + plan.dir * streamW * 0.35,
                                pose.lip.dy,
                              ),
                              toY: surfaceY,
                              width: streamW,
                              colorId: plan.colorId,
                              phase: _flightCtrl.value * plan.totalMs / 260,
                            ),
                          ),
                        ),
                      ),
                    PouringTube(
                      layout: l,
                      restLayers: plan.rest,
                      colorId: plan.colorId,
                      volume: pose.volume,
                      theta: pose.theta,
                      dir: plan.dir,
                      lip: pose.lip,
                      selected: pose.raised,
                    ),
                  ],
                );
              },
            ),
          );
        }
        children.add(Positioned.fill(child: BoardTutorialOverlay(layout: l)));
        return Stack(clipBehavior: Clip.none, children: children);
      },
    );
  }
}
