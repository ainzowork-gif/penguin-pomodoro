import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum PomodoroPhase { focus, breakTime }

enum TimerStatus { idle, running, paused }

class TimerSettings {
  final int focusMinutes;
  final int breakMinutes;

  const TimerSettings({
    this.focusMinutes = 25,
    this.breakMinutes = 5,
  });

  TimerSettings copyWith({int? focusMinutes, int? breakMinutes}) =>
      TimerSettings(
        focusMinutes: focusMinutes ?? this.focusMinutes,
        breakMinutes: breakMinutes ?? this.breakMinutes,
      );
}

class PomodoroTimerState {
  final TimerStatus status;
  final PomodoroPhase phase;
  final int remainingSeconds;
  final int sessionsCompleted;
  final TimerSettings settings;
  final bool justCompleted;

  const PomodoroTimerState({
    required this.status,
    required this.phase,
    required this.remainingSeconds,
    required this.sessionsCompleted,
    required this.settings,
    this.justCompleted = false,
  });

  factory PomodoroTimerState.initial() {
    const s = TimerSettings();
    return PomodoroTimerState(
      status: TimerStatus.idle,
      phase: PomodoroPhase.focus,
      remainingSeconds: s.focusMinutes * 60,
      sessionsCompleted: 0,
      settings: s,
    );
  }

  PomodoroTimerState copyWith({
    TimerStatus? status,
    PomodoroPhase? phase,
    int? remainingSeconds,
    int? sessionsCompleted,
    TimerSettings? settings,
    bool? justCompleted,
  }) =>
      PomodoroTimerState(
        status: status ?? this.status,
        phase: phase ?? this.phase,
        remainingSeconds: remainingSeconds ?? this.remainingSeconds,
        sessionsCompleted: sessionsCompleted ?? this.sessionsCompleted,
        settings: settings ?? this.settings,
        justCompleted: justCompleted ?? false,
      );

  String get formattedTime {
    final m = remainingSeconds ~/ 60;
    final s = remainingSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}

class PomodoroTimerNotifier extends Notifier<PomodoroTimerState> {
  Timer? _timer;

  @override
  PomodoroTimerState build() {
    ref.onDispose(() => _timer?.cancel());
    return PomodoroTimerState.initial();
  }

  void start() {
    if (state.status == TimerStatus.running) return;
    state = state.copyWith(status: TimerStatus.running);
    _tick();
  }

  void pause() {
    _timer?.cancel();
    state = state.copyWith(status: TimerStatus.paused);
  }

  void reset() {
    _timer?.cancel();
    state = PomodoroTimerState(
      status: TimerStatus.idle,
      phase: PomodoroPhase.focus,
      remainingSeconds: state.settings.focusMinutes * 60,
      sessionsCompleted: state.sessionsCompleted,
      settings: state.settings,
    );
  }

  void updateSettings(TimerSettings newSettings) {
    _timer?.cancel();
    state = PomodoroTimerState(
      status: TimerStatus.idle,
      phase: PomodoroPhase.focus,
      remainingSeconds: newSettings.focusMinutes * 60,
      sessionsCompleted: state.sessionsCompleted,
      settings: newSettings,
    );
  }

  void _tick() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.remainingSeconds <= 0) {
        _onPhaseComplete();
      } else {
        state = state.copyWith(remainingSeconds: state.remainingSeconds - 1);
      }
    });
  }

  void _onPhaseComplete() {
    _timer?.cancel();
    if (state.phase == PomodoroPhase.focus) {
      state = state.copyWith(
        phase: PomodoroPhase.breakTime,
        status: TimerStatus.running,
        remainingSeconds: state.settings.breakMinutes * 60,
        sessionsCompleted: state.sessionsCompleted + 1,
        justCompleted: true,
      );
      _tick();
    } else {
      state = state.copyWith(
        phase: PomodoroPhase.focus,
        status: TimerStatus.idle,
        remainingSeconds: state.settings.focusMinutes * 60,
        justCompleted: true,
      );
    }
  }
}

final pomodoroTimerProvider =
    NotifierProvider<PomodoroTimerNotifier, PomodoroTimerState>(
  PomodoroTimerNotifier.new,
);
