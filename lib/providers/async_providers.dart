import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// 5. FUTURE PROVIDER — Async data (API, DB read)
// Handles loading / error / data automatically. ref.invalidateSelf() for refresh.
// Advantage vs setState+Future: loading/error built-in; testable with override.
// ---------------------------------------------------------------------------

class User {
  User({required this.id, required this.name, required this.email});
  final String id;
  final String name;
  final String email;
}

/// Simulated API delay.
Future<User> _fetchUser() async {
  await Future<void>.delayed(const Duration(seconds: 1));
  return User(
    id: '1',
    name: 'Riverpod User',
    email: 'user@riverpod.dev',
  );
}

final currentUserProvider = FutureProvider<User>((ref) => _fetchUser());

// ---------------------------------------------------------------------------
// 6. FAMILY — Parameterized providers (e.g. fetch by id)
// Same provider type, different "instance" per parameter. Cached per param.
// Advantage: no global map; clean API for "item by id" patterns.
// ---------------------------------------------------------------------------

final itemByIdProvider =
    FutureProvider.autoDispose.family<Map<String, String>, String>((ref, id) async {
  await Future<void>.delayed(const Duration(milliseconds: 500));
  return {'id': id, 'name': 'Item $id', 'description': 'Description for $id'};
});
