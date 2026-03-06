import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/async_providers.dart';

/// Family: one provider type, different instance per parameter. ref.watch(itemByIdProvider('id')).
class FamilyScreen extends ConsumerStatefulWidget {
  const FamilyScreen({super.key});

  @override
  ConsumerState<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends ConsumerState<FamilyScreen> {
  String _selectedId = 'a';

  @override
  Widget build(BuildContext context) {
    final itemAsync = ref.watch(itemByIdProvider(_selectedId));

    return Scaffold(
      appBar: AppBar(title: const Text('Family modifier')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Same provider, different id → different cached result.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'a', label: Text('Item A')),
                ButtonSegment(value: 'b', label: Text('Item B')),
                ButtonSegment(value: 'c', label: Text('Item C')),
              ],
              selected: {_selectedId},
              onSelectionChanged: (s) => setState(() => _selectedId = s.first),
            ),
            const SizedBox(height: 24),
            itemAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
              data: (item) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ID: ${item['id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text('Name: ${item['name']}'),
                      Text('Description: ${item['description']}'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
