// Basic widget test for the To-Do List app: verifies the list renders and
// that tapping the add button navigates to the Add Task screen.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assignment_7/main.dart';

void main() {
  testWidgets('Task list renders and navigates to Add Task',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ToDoApp());

    // The list screen shows its title and the sample tasks.
    expect(find.text('To-Do List'), findsOneWidget);
    expect(find.text('Market Research'), findsOneWidget);

    // Tapping the floating action button opens the Add Task screen.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Add Task'), findsOneWidget);

    // The Add button navigates back to the task list.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await tester.pumpAndSettle();
    expect(find.text('To-Do List'), findsOneWidget);
  });
}
