import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/async_providers.dart';

/// FutureProvider: AsyncValue.loading / .error / .data. ref.listen for side effects (e.g. snackbar).
class AsyncScreen extends ConsumerWidget {
  const AsyncScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.listen: run side effect when state changes (e.g. show error snackbar).
    // Does not rebuild widget; use ref.watch for UI.
    ref.listen(currentUserProvider, (prev, next) {
      next.whenOrNull(
        error: (e, _) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        ),
      );
    });

    final userAsync = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FutureProvider'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(currentUserProvider),
          ),
        ],
      ),
      body: userAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $e', textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.invalidate(currentUserProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (user) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(user.email),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => ref.invalidate(currentUserProvider),
                child: const Text('Refresh'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
