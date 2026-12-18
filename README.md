# Todo List App

A two-screen todo list app built with Flutter and Dart.

## Screens

- **Todo List** (`/`): all todos with a checkbox, title and optional due date.
  Tap the checkbox to mark done, tap a todo to open it, tap the bin to delete,
  tap `+` to add. An empty list shows a message and an "Add your first todo"
  button.
- **Todo Detail** (`/todo/:id` and `/todo/new`): title (required), note and due
  date (optional). Save is disabled while the title is empty. Existing todos
  have a Delete button. An unknown id shows "Todo not found".

## Concepts used

- Theme: green and white theme (`lib/theme.dart`)
- Routing: named routes with `onGenerateRoute`
- Animation: slide and fade page transition, todo fade-in, animated done state
- State management: `ChangeNotifier` and `InheritedNotifier`
- Navigation: `Navigator.pushNamed` and `Navigator.pop`

## Project structure

```
lib/
  main.dart
  routes.dart
  theme.dart
  models/todo.dart
  state/todo_controller.dart
  screens/todo_list_screen.dart
  screens/todo_detail_screen.dart
```

## Run

```
flutter create .
flutter pub get
flutter run
```
