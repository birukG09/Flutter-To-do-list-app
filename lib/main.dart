import 'package:flutter/material.dart';

import 'routes.dart';
import 'screens/todo_detail_screen.dart';
import 'screens/todo_list_screen.dart';
import 'state/todo_controller.dart';
import 'theme.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatefulWidget {
  final String initialRoute;

  const TodoApp({super.key, this.initialRoute = AppRoutes.home});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  final TodoController _controller = TodoController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Route<void> _onGenerateRoute(RouteSettings settings) {
    final name = settings.name ?? AppRoutes.home;

    if (name == AppRoutes.newTodo) {
      return _slideRoute(const TodoDetailScreen(), settings);
    }
    if (name.startsWith('/todo/')) {
      final id = name.substring('/todo/'.length);
      return _slideRoute(TodoDetailScreen(todoId: id), settings);
    }
    return _slideRoute(const TodoListScreen(), settings);
  }

  @override
  Widget build(BuildContext context) {
    return TodoScope(
      controller: _controller,
      child: MaterialApp(
        title: 'Todo List',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        initialRoute: widget.initialRoute,
        onGenerateRoute: _onGenerateRoute,
      ),
    );
  }
}

// Page transition: slide in from the right while fading.
PageRoute<void> _slideRoute(Widget page, RouteSettings settings) {
  return PageRouteBuilder<void>(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final offset = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOutCubic));
      return SlideTransition(
        position: animation.drive(offset),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}
