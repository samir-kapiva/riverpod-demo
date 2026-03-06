import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/granular_rebuild_providers.dart';

/// Only the widget watching the changed provider rebuilds. "Last rebuilt" updates only for that widget.
class GranularRebuildsScreen extends ConsumerWidget {
  const GranularRebuildsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fine-grained rebuilds')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Change first name → only the first card rebuilds (see "Last rebuilt"). '
            'Same for last name. With setState the whole screen would rebuild.',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _RebuildWatch(
            label: 'First name',
            provider: firstNameProvider,
            onChanged: (v) => ref.read(firstNameProvider.notifier).state = v,
          ),
          const SizedBox(height: 16),
          _RebuildWatch(
            label: 'Last name',
            provider: lastNameProvider,
            onChanged: (v) => ref.read(lastNameProvider.notifier).state = v,
          ),
        ],
      ),
    );
  }
}

class _RebuildWatch extends ConsumerWidget {
  const _RebuildWatch({
    required this.label,
    required this.provider,
    required this.onChanged,
  });
  final String label;
  final StateProvider<String> provider;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(provider);
    // This timestamp updates only when THIS widget rebuilds.
    final rebuiltAt = DateTime.now().toString().substring(11, 19);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$label: $value', style: Theme.of(context).textTheme.titleMedium),
            Text('Last rebuilt: $rebuiltAt', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: 'Change $label'),
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
