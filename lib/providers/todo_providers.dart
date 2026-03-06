import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// 3. NOTIFIER PROVIDER — Complex state with an interface (add/remove/toggle)
// Use for: list state, cart, multi-field forms. Prefer over StateProvider
// when you have logic or validation. Advantage: immutable state + clear API.
// ---------------------------------------------------------------------------

class Todo {
  Todo({required this.id, required this.title, this.completed = false});
  final String id;
  final String title;
  final bool completed;

  Todo copyWith({String? id, String? title, bool? completed}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}

class TodosNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => [
        Todo(id: '1', title: 'Learn Provider', completed: true),
        Todo(id: '2', title: 'Learn StateProvider', completed: false),
        Todo(id: '3', title: 'Learn FutureProvider', completed: false),
      ];

  void add(String title) {
    state = [
      ...state,
      Todo(id: DateTime.now().millisecondsSinceEpoch.toString(), title: title),
    ];
  }

  void remove(String id) {
    state = state.where((t) => t.id != id).toList();
  }

  void toggle(String id) {
    state = state
        .map((t) => t.id == id ? t.copyWith(completed: !t.completed) : t)
        .toList();
  }
}

final todosProvider = NotifierProvider<TodosNotifier, List<Todo>>(() {
  return TodosNotifier();
});

// Filter for todos (all / active / completed)
enum TodoFilter { all, active, completed }

final todoFilterProvider = StateProvider<TodoFilter>((ref) => TodoFilter.all);

/// 4. COMBINING PROVIDERS — Derived state from multiple providers
/// ref.watch: rebuilds when any dependency changes. Only this provider (and
/// widgets watching it) recompute; others stay cached. Advantage: no manual
/// sync, fine-grained rebuilds.
final filteredTodosProvider = Provider<List<Todo>>((ref) {
  final todos = ref.watch(todosProvider);
  final filter = ref.watch(todoFilterProvider);
  switch (filter) {
    case TodoFilter.active:
      return todos.where((t) => !t.completed).toList();
    case TodoFilter.completed:
      return todos.where((t) => t.completed).toList();
    case TodoFilter.all:
      return todos;
  }
});
