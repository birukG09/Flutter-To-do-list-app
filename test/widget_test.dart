import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';

Future<void> addTodo(WidgetTester tester, String title) async {
  await tester.tap(find.byType(FloatingActionButton));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).first, title);
  await tester.pump();
  await tester.tap(find.widgetWithText(ElevatedButton, 'Save'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows empty state', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.pumpAndSettle();

    expect(find.text('No todos yet'), findsOneWidget);
    expect(find.text('Add your first todo'), findsOneWidget);
  });

  testWidgets('save is disabled while title is empty', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add your first todo'));
    await tester.pumpAndSettle();

    final save = find.widgetWithText(ElevatedButton, 'Save');
    expect(tester.widget<ElevatedButton>(save).onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'Buy milk');
    await tester.pump();
    expect(tester.widget<ElevatedButton>(save).onPressed, isNotNull);
  });

  testWidgets('can add, check off and delete a todo', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.pumpAndSettle();

    await addTodo(tester, 'Buy milk');
    expect(find.text('Buy milk'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.text('No todos yet'), findsOneWidget);
  });

  testWidgets('tapping a todo opens it and it can be deleted', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.pumpAndSettle();

    await addTodo(tester, 'Walk dog');
    await tester.tap(find.text('Walk dog'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Todo'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('No todos yet'), findsOneWidget);
  });

  testWidgets('unknown id shows Todo not found', (tester) async {
    await tester.pumpWidget(const TodoApp(initialRoute: '/todo/missing'));
    await tester.pumpAndSettle();

    expect(find.text('Todo not found'), findsOneWidget);
  });
}
