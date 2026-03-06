import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Explains testability: override any provider in tests without mounting the full tree.
/// Shows sample code and points to test file.
class TestableExampleScreen extends StatelessWidget {
  const TestableExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Testable: override providers')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'You can override any provider in tests. No setState, no mock widgets — '
            'just ProviderScope(overrides: [...]). See test/riverpod_overrides_test.dart.',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          SelectableText.rich(
            TextSpan(
              style: DefaultTextStyle.of(context).style.copyWith(
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
              children: [
                const TextSpan(text: '// In test: override provider\n'),
                const TextSpan(text: 'ProviderScope(\n  overrides: [\n'),
                const TextSpan(text: '    counterProvider.overrideWith((ref) => 42),\n'),
                const TextSpan(text: '  ],\n  child: MaterialApp(...),\n)\n'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const _CodeScreen(),
              ),
            ),
            icon: const Icon(Icons.code),
            label: const Text('View full test example'),
          ),
        ],
      ),
    );
  }
}

class _CodeScreen extends StatelessWidget {
  const _CodeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('test/riverpod_overrides_test.dart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: () {
              Clipboard.setData(const ClipboardData(
                text: _fullTestCode,
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Test code copied')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SelectableText(
          _fullTestCode,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
        ),
      ),
    );
  }
}

const String _fullTestCode = r'''
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_project/main.dart';
import 'package:riverpod_project/providers/counter_providers.dart';
import 'package:riverpod_project/screens/counter_screen.dart';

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
    // Override: counter starts at 100, not 0.
    expect(find.text('100'), findsOneWidget);
  });
}
''';
