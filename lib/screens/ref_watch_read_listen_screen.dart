import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Small demo: ref.watch (rebuild on change), ref.read (one-off), ref.listen (side effect).
final _demoCounterProvider = StateProvider<int>((ref) => 0);

class RefWatchReadListenScreen extends ConsumerStatefulWidget {
  const RefWatchReadListenScreen({super.key});

  @override
  ConsumerState<RefWatchReadListenScreen> createState() => _RefWatchReadListenScreenState();
}

class _RefWatchReadListenScreenState extends ConsumerState<RefWatchReadListenScreen> {
  @override
  void initState() {
    super.initState();
    // ref.read in initState (or anywhere): one-off read, no subscription.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final v = ref.read(_demoCounterProvider);
      debugPrint('ref.read on frame: $v');
    });
  }

  @override
  Widget build(BuildContext context) {
    // ref.watch: this widget rebuilds when _demoCounterProvider changes.
    final count = ref.watch(_demoCounterProvider);

    // ref.listen: run callback when provider changes; does not rebuild.
    ref.listen<int>(_demoCounterProvider, (prev, next) {
      if (prev != null && next > prev && next % 3 == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('ref.listen: count is now $next (multiple of 3)')),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('ref.watch / ref.read / ref.listen')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '• ref.watch: value below updates when you tap +/-\n'
              '• ref.read: used in initState (see console) and in onPressed\n'
              '• ref.listen: shows snackbar when count is a multiple of 3',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Text('Count (ref.watch): $count', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => ref.read(_demoCounterProvider.notifier).state--,
                  icon: const Icon(Icons.remove),
                ),
                IconButton(
                  onPressed: () => ref.read(_demoCounterProvider.notifier).state++,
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
