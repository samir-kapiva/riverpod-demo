import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/repository_example_providers.dart';

/// State is updated by UserRepository (via Ref), not by the widget.
/// The widget only calls repository.refresh(); the repo fetches and updates state.
class RepositoryExampleScreen extends ConsumerWidget {
  const RepositoryExampleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userStateProvider);
    final repository = ref.read(userRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('State from repo/service'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'State is updated inside UserRepository using Ref — no widget setState.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            userState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Column(
                children: [
                  Text('Error: $e', textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => repository.refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
              data: (user) => user == null
                  ? const Text('No user loaded. Tap Refresh or Simulate background.')
                  : Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name,
                                style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 4),
                            Text(user.email),
                          ],
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: userState.isLoading ? null : () => repository.refresh(),
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh (widget calls repo; repo updates state)'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                // Simulate something that happens in the background (e.g. push,
                // timer, or another service). After 2s the REPOSITORY updates
                // state — no user tap, no setState in widget.
                Future<void>.delayed(const Duration(seconds: 2), () {
                  ref.read(userRepositoryProvider).refresh();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('In 2s the repository will refresh (no tap).')),
                );
              },
              icon: const Icon(Icons.schedule),
              label: const Text('Simulate background update in 2s'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => repository.clear(),
              child: const Text('Clear'),
            ),
          ],
        ),
      ),
    );
  }
}
