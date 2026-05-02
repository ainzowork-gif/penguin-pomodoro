import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import '../../../core/providers/timer_provider.dart';

class PenguinAnimationWidget extends ConsumerStatefulWidget {
  const PenguinAnimationWidget({super.key});

  @override
  ConsumerState<PenguinAnimationWidget> createState() =>
      _PenguinAnimationWidgetState();
}

class _PenguinAnimationWidgetState
    extends ConsumerState<PenguinAnimationWidget> {
  VideoPlayerController? _focusCtrl;
  VideoPlayerController? _breakCtrl;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final focus =
        VideoPlayerController.asset('assets/videos/penguin_focus.mp4');
    final brk =
        VideoPlayerController.asset('assets/videos/penguin_break.mp4');

    await Future.wait([focus.initialize(), brk.initialize()]);
    await Future.wait([focus.setLooping(true), brk.setLooping(true)]);
    await Future.wait([focus.setVolume(0), brk.setVolume(0)]);

    if (!mounted) return;

    setState(() {
      _focusCtrl = focus;
      _breakCtrl = brk;
      _ready = true;
    });

    _syncVideos(ref.read(pomodoroTimerProvider));
  }

  void _syncVideos(PomodoroTimerState s) {
    if (!_ready) return;
    final running = s.status == TimerStatus.running;
    if (running && s.phase == PomodoroPhase.focus) {
      _focusCtrl!.play();
      _breakCtrl!.pause();
    } else if (running && s.phase == PomodoroPhase.breakTime) {
      _breakCtrl!.play();
      _focusCtrl!.pause();
    } else {
      _focusCtrl!.pause();
      _breakCtrl!.pause();
    }
  }

  @override
  void dispose() {
    _focusCtrl?.dispose();
    _breakCtrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<PomodoroTimerState>(pomodoroTimerProvider, (prev, next) {
      if (prev?.status != next.status || prev?.phase != next.phase) {
        _syncVideos(next);
      }
    });

    final phase = ref.watch(
      pomodoroTimerProvider.select((s) => s.phase),
    );
    final status = ref.watch(
      pomodoroTimerProvider.select((s) => s.status),
    );

    final showFocus =
        phase == PomodoroPhase.focus || status == TimerStatus.idle;

    final size = MediaQuery.sizeOf(context);
    final videoSize = (size.shortestSide * 0.45).clamp(240.0, 420.0);

    if (!_ready) {
      return SizedBox(
        width: videoSize,
        height: videoSize,
        child: const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF3B82F6),
            strokeWidth: 2,
          ),
        ),
      );
    }

    return SizedBox(
      width: videoSize,
      height: videoSize,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedOpacity(
            opacity: showFocus ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: VideoPlayer(_focusCtrl!),
          ),
          AnimatedOpacity(
            opacity: !showFocus ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: VideoPlayer(_breakCtrl!),
          ),
        ],
      ),
    );
  }
}
