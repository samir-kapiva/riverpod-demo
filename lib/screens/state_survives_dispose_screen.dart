import 'package:flutter/material.dart';
import 'package:riverpod_project/screens/counter_screen.dart';

/// Explains that state lives in the provider, not the widget. Navigating away
/// and back keeps the (persistent) counter value — no lifting state up.
class StateSurvivesDisposeScreen extends StatelessWidget {
  const StateSurvivesDisposeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State survives widget dispose')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'With setState, the counter lives in the State object. When you pop the screen, '
              'that State is disposed and the value is lost. To share state you must "lift it up" '
              'to a common ancestor.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'With Riverpod, state lives in the provider. When you leave the Counter screen, '
              'the widget is disposed but the provider (and its value) stays. Tap "Open Counter" below, '
              'increment, press back, then open Counter again — the value is still there.',
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CounterScreen()),
              ),
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Open Counter (try: increment → back → open again)'),
            ),
          ],
        ),
      ),
    );
  }
}
