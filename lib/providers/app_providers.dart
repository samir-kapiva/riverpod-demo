import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// 1. PROVIDER — Immutable / computed / dependency injection
// Use for: services, config, derived state that doesn't change from UI.
// Advantage vs setState: no BuildContext, testable via overrides, reusable.
// ---------------------------------------------------------------------------

/// App-level config. Never changes from UI; good candidate for Provider.
final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig(
    appName: 'Riverpod Demo',
    supportEmail: 'support@example.com',
  );
});

class AppConfig {
  const AppConfig({
    required this.appName,
    required this.supportEmail,
  });
  final String appName;
  final String supportEmail;
}

/// Theme mode: read by app, updated elsewhere. Exposed as Provider for reactivity.
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

/// Same type (String) from different providers — no conflict. With InheritedProvider
/// you'd have one Provider for String; here we can have many. Compile-safe: typo = compile error.
final cityProvider = Provider<String>((ref) => 'London');
final countryProvider = Provider<String>((ref) => 'England');
