import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class TimerState {
  final int seconds;
  final bool isRunning;

  const TimerState({
    this.seconds = 0,
    this.isRunning = false,
  });
}

class TimerNotifier extends StateNotifier<TimerState> {
  TimerNotifier() : super(const TimerState());

  Timer? _timer;

  void start() {
    if (state.isRunning) return;

    state = TimerState(
      seconds: state.seconds,
      isRunning: true,
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      state = TimerState(
        seconds: state.seconds + 1,
        isRunning: true,
      );
    });
  }

  void pause() {
    _timer?.cancel();
    _timer = null;

    state = TimerState(
      seconds: state.seconds,
      isRunning: false,
    );
  }

  void reset() {
    _timer?.cancel();
    _timer = null;

    state = const TimerState();
  }

  String get formattedTime {
    final minutes = state.seconds ~/ 60;
    final remainingSeconds = state.seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final timerProvider =
    StateNotifierProvider<TimerNotifier, TimerState>((ref) {
  return TimerNotifier();
});