import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/app_providers.dart';
import 'package:riverpod_project/screens/demo_home_screen.dart';

void main() {
  runApp(
    // ProviderScope is required at the root so all providers are available.
    const ProviderScope(
      child: RiverpodDemoApp(),
    ),
  );
}

class RiverpodDemoApp extends ConsumerWidget {
  const RiverpodDemoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp(
      title: ref.watch(appConfigProvider).appName,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      themeMode: themeMode,
      home: const DemoHomeScreen(),
    );
  }
}
