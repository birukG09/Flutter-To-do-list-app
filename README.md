# Todo List App

This is a simple todo list app I made with Flutter. It has 2 screens.

## Screens

**Todo List screen**
Shows all your todos. Each todo has a checkbox, a title and a due date if you added one.
- tap the checkbox to mark it as done
- tap a todo to open it
- tap the bin to delete it
- tap + to add a new todo

If the list is empty it shows a message and a button to add your first todo.

**Todo Detail screen**
This is where you add or edit a todo. You must write a title. The note and due date are optional. The save button is disabled until you type a title. If the todo already exists there is also a delete button. If the todo is not found it shows "Todo not found".

## What I used

- green and white theme
- named routes
- animations (page slide and fade, todos fade in, animation when you mark a todo as done)
- ChangeNotifier and InheritedNotifier for state
- Navigator.pushNamed and Navigator.pop

## Folder structure

```
lib/
  main.dart
  routes.dart
  theme.dart
  models/todo.dart
  state/todo_controller.dart
  screens/todo_list_screen.dart
  screens/todo_detail_screen.dart
