import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../routes.dart';
import '../state/todo_controller.dart';
import '../theme.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = TodoScope.of(context).todos;

    return Scaffold(
      appBar: AppBar(title: const Text('My Todos')),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: todos.isEmpty
            ? const _EmptyView(key: ValueKey('empty'))
            : ListView.builder(
                key: const ValueKey('list'),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                itemCount: todos.length,
                itemBuilder: (context, index) => _TodoTile(
                  key: ValueKey(todos[index].id),
                  todo: todos[index],
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.newTodo),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, size: 80, color: kBorderGreen),
          const SizedBox(height: 12),
          const Text(
            'No todos yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.newTodo),
            child: const Text('Add your first todo'),
          ),
        ],
      ),
    );
  }
}

class _TodoTile extends StatelessWidget {
  final Todo todo;

  const _TodoTile({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final controller = TodoScope.read(context);

    // Fade and slide up when a todo first appears.
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      // Color change animates when a todo is checked off.
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: todo.isDone ? kLightGreen : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kBorderGreen),
        ),
        child: ListTile(
          onTap: () =>
              Navigator.pushNamed(context, AppRoutes.detail(todo.id)),
          leading: Checkbox(
            value: todo.isDone,
            activeColor: kGreen,
            onChanged: (_) => controller.toggle(todo.id),
          ),
          title: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: TextStyle(
              fontSize: 16,
              color: todo.isDone ? kTextMuted : kTextDark,
              decoration:
                  todo.isDone ? TextDecoration.lineThrough : TextDecoration.none,
            ),
            child: Text(todo.title),
          ),
          subtitle: todo.dueDate == null
              ? null
              : Text(
                  'Due ${formatDate(todo.dueDate!)}',
                  style: const TextStyle(color: kTextMuted),
                ),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            color: kGreen,
            onPressed: () => controller.remove(todo.id),
          ),
        ),
      ),
    );
  }
}
