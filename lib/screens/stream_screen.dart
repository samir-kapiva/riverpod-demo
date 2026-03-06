import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/stream_providers.dart';

/// StreamProvider: same AsyncValue API; rebuilds on each stream event.
class StreamScreen extends ConsumerWidget {
  const StreamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeAsync = ref.watch(timeStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('StreamProvider')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Stream of integers (every second)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          timeAsync.when(
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('Error: $e'),
            data: (seconds) => Text(
              'Elapsed: $seconds seconds',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ],
      ),
    );
  }
}
