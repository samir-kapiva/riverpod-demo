import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_project/providers/counter_providers.dart';
import 'package:riverpod_project/screens/counter_screen.dart';

/// Example: override any provider in tests — no real deps, no full widget tree.
void main() {
  testWidgets('Counter with overridden provider', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          counterProvider.overrideWith((ref) => 100),
        ],
        child: MaterialApp(home: const CounterScreen()),
      ),
    );
    expect(find.text('100'), findsOneWidget);
  });
}
