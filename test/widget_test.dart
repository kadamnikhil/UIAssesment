import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_assessment/screens/home.dart';

void main() {
  testWidgets('Home screen shows the cosmic clock', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pump();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text("GOAL'S"), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
