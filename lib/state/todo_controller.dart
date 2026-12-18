import 'package:flutter/material.dart';

import '../models/todo.dart';

// Holds the list of todos and tells the UI when it changes.
class TodoController extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  Todo? byId(String id) {
    for (final todo in _todos) {
      if (todo.id == id) return todo;
    }
    return null;
  }

  void add(String title, String note, DateTime? dueDate) {
    _todos.insert(
      0,
      Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        note: note,
        dueDate: dueDate,
      ),
    );
    notifyListeners();
  }

  void update(String id, String title, String note, DateTime? dueDate) {
    final todo = byId(id);
    if (todo == null) return;
    todo.title = title;
    todo.note = note;
    todo.dueDate = dueDate;
    notifyListeners();
  }

  void toggle(String id) {
    final todo = byId(id);
    if (todo == null) return;
    todo.isDone = !todo.isDone;
    notifyListeners();
  }

  void remove(String id) {
    _todos.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}

// Makes the controller available to every screen below it.
class TodoScope extends InheritedNotifier<TodoController> {
  const TodoScope({
    super.key,
    required TodoController controller,
    required super.child,
  }) : super(notifier: controller);

  // Use in build(): the widget rebuilds when todos change.
  static TodoController of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TodoScope>()!.notifier!;
  }

  // Use in handlers and initState: no rebuild needed.
  static TodoController read(BuildContext context) {
    final element =
        context.getElementForInheritedWidgetOfExactType<TodoScope>()!;
    return (element.widget as TodoScope).notifier!;
  }
}
