import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_project/providers/todo_providers.dart';

/// NotifierProvider: complex state + methods. Combined provider: filtered list.
class TodosScreen extends ConsumerStatefulWidget {
  const TodosScreen({super.key});

  @override
  ConsumerState<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends ConsumerState<TodosScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(todoFilterProvider);
    final todos = ref.watch(filteredTodosProvider); // combined provider
    final notifier = ref.read(todosProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('NotifierProvider + combined')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'New todo',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (v) {
                      if (v.trim().isEmpty) return;
                      notifier.add(v.trim());
                      _controller.clear();
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    final t = _controller.text.trim();
                    if (t.isEmpty) return;
                    notifier.add(t);
                    _controller.clear();
                  },
                ),
              ],
            ),
          ),
          SegmentedButton<TodoFilter>(
            segments: const [
              ButtonSegment(value: TodoFilter.all, label: Text('All')),
              ButtonSegment(value: TodoFilter.active, label: Text('Active')),
              ButtonSegment(value: TodoFilter.completed, label: Text('Done')),
            ],
            selected: {filter},
            onSelectionChanged: (s) {
              ref.read(todoFilterProvider.notifier).state = s.first;
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (_, i) {
                final t = todos[i];
                return ListTile(
                  leading: Checkbox(
                    value: t.completed,
                    onChanged: (_) => notifier.toggle(t.id),
                  ),
                  title: Text(
                    t.title,
                    style: TextStyle(
                      decoration: t.completed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => notifier.remove(t.id),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
