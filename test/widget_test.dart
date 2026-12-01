import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:api_call/main.dart';

/// Scrolls a button into view, then taps it.
Future<void> tapButton(WidgetTester tester, String text) async {
  final button = find.text(text);
  await tester.ensureVisible(button);
  await tester.tap(button);
}

void main() {
  testWidgets('Signup -> OTP -> Login -> Home -> task screens', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Create Account'), findsOneWidget);

    await tapButton(tester, 'Sign Up');
    await tester.pumpAndSettle();
    expect(find.text('Verify Email'), findsOneWidget);

    await tapButton(tester, 'Verify');
    await tester.pumpAndSettle(const Duration(seconds: 4));
    expect(find.text('Welcome Back'), findsOneWidget);

    await tapButton(tester, 'Log In');
    await tester.pumpAndSettle();
    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('Learn Flutter widgets'), findsOneWidget);

    await tester.tap(find.text('New Task'));
    await tester.pumpAndSettle();
    expect(find.text('What do you need to do?'), findsOneWidget);
    await tapButton(tester, 'Create Task');
    await tester.pumpAndSettle(const Duration(seconds: 4));

    await tester.tap(find.text('Edit').first);
    await tester.pumpAndSettle();
    expect(find.text('Edit Task'), findsOneWidget);
    expect(find.text('Learn Flutter widgets'), findsOneWidget); // prefilled
    await tapButton(tester, 'Update Task');
    await tester.pumpAndSettle(const Duration(seconds: 4));

    await tester.tap(find.text('Delete').first);
    await tester.pumpAndSettle();
    expect(find.text('Delete task?'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Delete'),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 4));
    expect(find.text('Delete task?'), findsNothing);
  });
}
