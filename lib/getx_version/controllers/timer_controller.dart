import 'dart:async';
import 'package:get/get.dart';

class TimerController extends GetxController {
  final RxInt seconds = 0.obs;
  final RxBool isRunning = false.obs;

  Timer? _timer;

  void start() {
    if (isRunning.value) return;

    isRunning.value = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      seconds.value++;
    });
  }

  void pause() {
    _timer?.cancel();
    _timer = null;
    isRunning.value = false;
  }

  void reset() {
    pause();
    seconds.value = 0;
  }

  String get formattedTime {
    final minutes = seconds.value ~/ 60;
    final remainingSeconds = seconds.value % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}