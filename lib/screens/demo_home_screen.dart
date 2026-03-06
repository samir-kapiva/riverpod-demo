import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/app_providers.dart';
import 'package:riverpod_project/screens/why_riverpod_screen.dart';
import 'package:riverpod_project/screens/counter_screen.dart';
import 'package:riverpod_project/screens/todos_screen.dart';
import 'package:riverpod_project/screens/async_screen.dart';
import 'package:riverpod_project/screens/stream_screen.dart';
import 'package:riverpod_project/screens/family_screen.dart';
import 'package:riverpod_project/screens/repository_example_screen.dart';

class DemoHomeScreen extends ConsumerWidget {
  const DemoHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(config.appName),
        actions: [
          IconButton(
            icon: Icon(
              ref.watch(themeModeProvider) == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).state =
                  ref.read(themeModeProvider) == ThemeMode.dark
                      ? ThemeMode.light
                      : ThemeMode.dark;
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(
            title: Text('Why Riverpod?', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('Advantages vs setState, Provider, BLoC'),
          ),
          _DemoTile(
            title: 'Why Riverpod?',
            subtitle: 'Comparison with other state solutions',
            icon: Icons.info_outline,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WhyRiverpodScreen()),
            ),
          ),
          const Divider(),
          const ListTile(
            title: Text('Provider types', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          _DemoTile(
            title: 'StateProvider',
            subtitle: 'Counter + autoDispose counter',
            icon: Icons.add_circle_outline,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CounterScreen()),
            ),
          ),
          _DemoTile(
            title: 'NotifierProvider + combined',
            subtitle: 'Todo list with filter (ref.watch)',
            icon: Icons.list,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TodosScreen()),
            ),
          ),
          _DemoTile(
            title: 'FutureProvider',
            subtitle: 'Async user + loading/error states',
            icon: Icons.person,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AsyncScreen()),
            ),
          ),
          _DemoTile(
            title: 'StreamProvider',
            subtitle: 'Real-time stream (timer)',
            icon: Icons.timer,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const StreamScreen()),
            ),
          ),
          _DemoTile(
            title: 'Family modifier',
            subtitle: 'Parameterized provider (item by id)',
            icon: Icons.link,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FamilyScreen()),
            ),
          ),
          _DemoTile(
            title: 'State from repo/service',
            subtitle: 'Repository holds Ref and updates state (no setState)',
            icon: Icons.storage,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RepositoryExampleScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoTile extends StatelessWidget {
  const _DemoTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
