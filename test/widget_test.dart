// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

<<<<<<< HEAD
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
=======
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
>>>>>>> 2e006e5d77b9e3950b39cf0860809ed9c5b514d5

import 'package:skill_swap_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
<<<<<<< HEAD
    await tester.pumpWidget(const SkillSwapApp());
=======
    await tester.pumpWidget(const MyApp());
>>>>>>> 2e006e5d77b9e3950b39cf0860809ed9c5b514d5

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
