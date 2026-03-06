import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// State updates from REPOSITORY / SERVICE (no widget setState)
// The repository holds Ref and updates state when it fetches data.
// Widgets only trigger repository.refresh(); the actual state change
// happens inside the repository.
// ---------------------------------------------------------------------------

class User {
  User({required this.id, required this.name, required this.email});
  final String id;
  final String name;
  final String email;
}

/// Service: plain class, no Ref. Does I/O only.
class ApiService {
  Future<User> fetchUser() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return User(
      id: '1',
      name: 'User from Repository',
      email: 'repo@riverpod.dev',
    );
  }
}

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

/// Notifier holds user state. Repository will update it via ref.
class UserStateNotifier extends Notifier<AsyncValue<User?>> {
  @override
  AsyncValue<User?> build() => const AsyncValue.data(null);

  void setUser(User user) {
    state = AsyncValue.data(user);
  }

  void setLoading() {
    state = const AsyncValue.loading();
  }

  void setError(Object err, StackTrace st) {
    state = AsyncValue.error(err, st);
  }

  void clear() {
    state = const AsyncValue.data(null);
  }
}

final userStateProvider =
    NotifierProvider<UserStateNotifier, AsyncValue<User?>>(UserStateNotifier.new);

/// Repository receives Ref and updates state from non-widget code.
/// When refresh() runs, it updates userStateProvider — no widget is calling
/// setState or ref.read(notifier).state; the repo does it.
class UserRepository {
  UserRepository(this._ref);
  final Ref _ref;

  Future<void> refresh() async {
    final notifier = _ref.read(userStateProvider.notifier);
    notifier.setLoading();
    try {
      final api = _ref.read(apiServiceProvider);
      final user = await api.fetchUser();
      notifier.setUser(user);
    } catch (e, st) {
      notifier.setError(e, st);
    }
  }

  void clear() {
    _ref.read(userStateProvider.notifier).clear();
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref);
});
