import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/app_providers.dart';

/// Two different providers both exposing String. No "ancestor not found";
/// ref.watch(cityProvider) and ref.watch(countryProvider) are compile-safe (typo = error).
class SameTypeProvidersScreen extends ConsumerWidget {
  const SameTypeProvidersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(cityProvider);
    final country = ref.watch(countryProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Same type, different providers')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Both are Provider<String>. With InheritedProvider you could not have '
              'two different Provider<String> for different meanings. Typo in provider '
              'name (e.g. cityProviderr) = compile error.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                title: const Text('City'),
                subtitle: Text(city),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Country'),
                subtitle: Text(country),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
