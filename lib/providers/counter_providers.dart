import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// 2. STATE PROVIDER — Simple mutable state (primitives, enums)
// Use for: counters, toggles, filter type, form field value.
// Advantage: minimal boilerplate; avoid for complex state (use NotifierProvider).
// ---------------------------------------------------------------------------

final counterProvider = StateProvider<int>((ref) => 0);

/// autoDispose: state is destroyed when no listener remains (e.g. when leaving screen).
/// Advantage: no memory leak; good for screen-local state.
final counterAutoDisposeProvider =
    StateProvider.autoDispose<int>((ref) => 0);
