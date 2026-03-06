import 'package:flutter/material.dart';
import 'package:riverpod_project/screens/async_screen.dart';
import 'package:riverpod_project/screens/counter_screen.dart';
import 'package:riverpod_project/screens/family_screen.dart';
import 'package:riverpod_project/screens/granular_rebuilds_screen.dart';
import 'package:riverpod_project/screens/repository_example_screen.dart';
import 'package:riverpod_project/screens/same_type_providers_screen.dart';
import 'package:riverpod_project/screens/state_survives_dispose_screen.dart';
import 'package:riverpod_project/screens/stream_screen.dart';
import 'package:riverpod_project/screens/todos_screen.dart';
import 'package:riverpod_project/screens/testable_example_screen.dart';
import 'package:riverpod_project/screens/ref_watch_read_listen_screen.dart';

/// Each point links to a demo screen that illustrates it.
class WhyRiverpodScreen extends StatelessWidget {
  const WhyRiverpodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Why Riverpod?')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Section(
            title: 'vs setState',
            points: [
              _Point('Use state anywhere (repos, services)', const RepositoryExampleScreen()),
              _Point('State survives widget dispose; no lifting state up', const StateSurvivesDisposeScreen()),
              _Point('Fine-grained rebuilds: only watchers rebuild', const GranularRebuildsScreen()),
              _Point('Testable: override any provider in tests', const TestableExampleScreen()),
            ],
          ),
          _Section(
            title: 'vs Provider (inherited)',
            points: [
              _Point('Compile-safe: typo = compile error', const SameTypeProvidersScreen()),
              _Point('No widget tree dependency; no "ancestor not found"', const RepositoryExampleScreen()),
              _Point('Same type from different providers is fine', const SameTypeProvidersScreen()),
              _Point('Scoped overrides and ProviderScope for testing', const TestableExampleScreen()),
            ],
          ),
          _Section(
            title: 'vs BLoC / Cubit',
            points: [
              _Point('Less boilerplate: StateProvider or Notifier enough', const CounterScreen()),
              _Point('Built-in async: FutureProvider', const AsyncScreen()),
              _Point('Built-in async: StreamProvider', const StreamScreen()),
              _Point('Combining state: ref.watch(A) + ref.watch(B) in a Provider', const TodosScreen()),
              _Point('Read any provider from anywhere', const RepositoryExampleScreen()),
            ],
          ),
          _Section(
            title: 'Key concepts in this demo',
            points: [
              _Point('Provider / StateProvider / NotifierProvider', const CounterScreen()),
              _Point('FutureProvider / StreamProvider + AsyncValue', const AsyncScreen()),
              _Point('.family and .autoDispose', const FamilyScreen()),
              _Point('ref.watch / ref.read / ref.listen', const RefWatchReadListenScreen()),
              _Point('Combining: Provider that ref.watches others', const TodosScreen()),
            ],
          ),
        ],
      ),
    );
  }
}

class _Point {
  const _Point(this.text, this.screen);
  final String text;
  final Widget screen;
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.points});
  final String title;
  final List<_Point> points;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...points.map((p) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(p.text, style: const TextStyle(fontSize: 14)),
                  subtitle: const Text('Tap to open example', style: TextStyle(fontSize: 12)),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => p.screen),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
