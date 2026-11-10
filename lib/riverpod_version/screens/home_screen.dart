import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/counter_provider.dart';
import '../providers/timer_provider.dart';
import '../services/lifecycle_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final LifecycleService lifecycleService;

  @override
  void initState() {
    super.initState();

    lifecycleService = LifecycleService(
      isRunning: () => ref.read(timerProvider).isRunning,
      pauseTimer: () => ref.read(timerProvider.notifier).pause(),
      startTimer: () => ref.read(timerProvider.notifier).start(),
    );

    lifecycleService.startObserving();
  }

  @override
  void dispose() {
    lifecycleService.stopObserving();

    ref.read(timerProvider.notifier).reset();
    ref.read(counterProvider.notifier).reset();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        title: const Text(
          'State Management App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF2563EB),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildCounterCard(),
            const SizedBox(height: 20),
            _buildTimerCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterCard() {
    final count = ref.watch(counterProvider);

    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(
              Icons.calculate_rounded,
              size: 45,
              color: Color(0xFF2563EB),
            ),
            const SizedBox(height: 12),
            const Text(
              'Counter',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 55,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2563EB),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCounterButton(
                  icon: Icons.remove,
                  color: Colors.orange,
                  onPressed: () {
                    ref.read(counterProvider.notifier).decrement();
                  },
                ),
                const SizedBox(width: 20),
                _buildCounterButton(
                  icon: Icons.add,
                  color: const Color(0xFF2563EB),
                  onPressed: () {
                    ref.read(counterProvider.notifier).increment();
                  },
                ),
              ],
            ),
            const SizedBox(height: 15),
            TextButton.icon(
              onPressed: () {
                ref.read(counterProvider.notifier).reset();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Counter'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerCard() {
    final timerState = ref.watch(timerProvider);
    final timerNotifier = ref.read(timerProvider.notifier);

    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(
              Icons.timer_rounded,
              size: 45,
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            const Text(
              'Timer',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              timerNotifier.formattedTime,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              timerState.isRunning ? 'Running' : 'Paused',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: timerState.isRunning
                    ? Colors.green
                    : Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: timerState.isRunning
                      ? null
                      : timerNotifier.start,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: timerState.isRunning
                      ? timerNotifier.pause
                      : null,
                  icon: const Icon(Icons.pause),
                  label: const Text('Pause'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: timerNotifier.reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Timer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 55,
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
        ),
        child: Icon(icon, size: 28),
      ),
    );
  }
}