import 'package:flutter/widgets.dart';

class LifecycleService extends WidgetsBindingObserver {
  final bool Function() isRunning;
  final VoidCallback pauseTimer;
  final VoidCallback startTimer;

  bool _wasRunning = false;

  LifecycleService({
    required this.isRunning,
    required this.pauseTimer,
    required this.startTimer,
  });

  void startObserving() {
    WidgetsBinding.instance.addObserver(this);
  }

  void stopObserving() {
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      if (isRunning()) {
        _wasRunning = true;
        pauseTimer();
      }
    } else if (state == AppLifecycleState.resumed) {
      if (_wasRunning) {
        _wasRunning = false;
        startTimer();
      }
    }
  }
}