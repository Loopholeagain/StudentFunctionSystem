// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Student record form renders and can add a student', (WidgetTester tester) async {
    await tester.pumpWidget(const StudentRecordsApp());

    // Should show the title and form inputs.
    expect(find.text('Student Record Management'), findsOneWidget);
    expect(find.text('Add / Update Student'), findsOneWidget);

    // Enter data into the form and submit.
    await tester.enterText(find.byType(TextFormField).at(0), 'Alice');
    await tester.enterText(find.byType(TextFormField).at(1), '21');
    await tester.enterText(find.byType(TextFormField).at(2), 'Math');

    await tester.tap(find.text('Add Student'));
    await tester.pumpAndSettle();

    // New student should appear in the table.
    expect(find.text('Alice'), findsOneWidget);
    expect(find.text('21'), findsOneWidget);
    expect(find.text('Math'), findsOneWidget);
  });
}
