// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:joomia/main.dart';  // ← Correct import for your project

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());  // ← Use MyApp() - standard name

    // The default test expects a counter starting at '0'.
    // If your real app doesn't have this counter UI, this will fail — that's OK!
    // You can either:
    //   A) Keep it as a smoke test (just checks app builds without crashing)
    //   B) Modify expectations to match your real UI (e.g. find.text('Joomia'))

    // For now — assuming you still have or want the default counter demo:
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon (if it exists in your UI)
    final Finder addButton = find.byIcon(Icons.add);
    if (addButton.evaluate().isNotEmpty) {
      await tester.tap(addButton);
      await tester.pump();

      expect(find.text('0'), findsNothing);
      expect(find.text('1'), findsOneWidget);
    } else {
      // If your app doesn't have the counter, just verify the app builds
      expect(find.byType(MaterialApp), findsOneWidget); // or find.text('Joomia'), etc.
    }
  });
}