import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_assessment/screens/home.dart';

void main() {
  testWidgets('Home screen shows the cosmic clock', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pump();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text("GOAL'S"), findsOneWidget);
    expect(find.text("TODAY'S NUMEROLOGY"), findsOneWidget);
    expect(find.text('Lucky Number'), findsOneWidget);

    final cardFinder = find.byKey(const Key('numerology_card'));
    expect(cardFinder, findsOneWidget);
    expect(
      tester.getSemantics(cardFinder).hint,
      'Double tap to reveal your lucky number',
    );

    await tester.ensureVisible(cardFinder);
    await tester.pump();
    await tester.tap(cardFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 900));

    expect(
      tester.getSemantics(cardFinder).hint,
      'Lucky number 5 revealed',
    );

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
