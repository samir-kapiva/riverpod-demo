import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/counter_providers.dart';

/// StateProvider: ref.read(provider.notifier).state = newValue
/// autoDispose: state disposed when screen is popped (no listeners).
class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    final countAuto = ref.watch(counterAutoDisposeProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('StateProvider & autoDispose')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Persistent counter (survives when you leave screen)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () =>
                      ref.read(counterProvider.notifier).state--,
                  icon: const Icon(Icons.remove),
                ),
                Text('$count', style: Theme.of(context).textTheme.headlineMedium),
                IconButton(
                  onPressed: () =>
                      ref.read(counterProvider.notifier).state++,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'AutoDispose counter (resets when you leave screen)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () =>
                      ref.read(counterAutoDisposeProvider.notifier).state--,
                  icon: const Icon(Icons.remove),
                ),
                Text('$countAuto', style: Theme.of(context).textTheme.headlineMedium),
                IconButton(
                  onPressed: () =>
                      ref.read(counterAutoDisposeProvider.notifier).state++,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
