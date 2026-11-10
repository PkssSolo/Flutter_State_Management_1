import 'package:flutter/widgets.dart';
import '../controllers/timer_controller.dart';

class LifecycleService extends WidgetsBindingObserver {
  final TimerController timerController;

  bool _wasRunning = false;

  LifecycleService(this.timerController);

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
      if (timerController.isRunning.value) {
        _wasRunning = true;
        timerController.pause();
      }
    } else if (state == AppLifecycleState.resumed) {
      if (_wasRunning) {
        _wasRunning = false;
        timerController.start();
      }
    }
  }
}