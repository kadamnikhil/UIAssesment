import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_assessment/screens/home.dart';
import 'package:ui_assessment/screens/insights.dart';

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

  testWidgets('Insights screen renders astrology and numerology sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: InsightsPage()));
    await tester.pump();

    expect(find.text('Insights'), findsWidgets);
    expect(find.text('Gilli Gaurav Singh'), findsOneWidget);
    expect(find.text('You • Sept 22, 2001'), findsOneWidget);
    expect(find.text('ASTROLOGY'), findsOneWidget);

    final mainScroll = find.byType(Scrollable).first;

    await tester.scrollUntilVisible(
      find.text("Your today's horoscope"),
      250,
      scrollable: mainScroll,
    );
    expect(find.text("Your today's horoscope"), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Fun Facts'),
      250,
      scrollable: mainScroll,
    );
    expect(find.text('Favourable Direction'), findsOneWidget);
    expect(find.text('North'), findsOneWidget);
    expect(find.text('Lucky Colour'), findsOneWidget);
    expect(find.text('Pink'), findsOneWidget);
    expect(find.text('Fun Facts'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('NUMEROLOGY'),
      300,
      scrollable: mainScroll,
    );
    await tester.pump();

    expect(find.text('NUMEROLOGY'), findsOneWidget);
    final numerologyCard = find.byKey(const Key('numerology_card'));
    expect(numerologyCard, findsOneWidget);
    expect(
      tester.getSemantics(numerologyCard).hint,
      'Lucky number 5 revealed',
    );

    await tester.scrollUntilVisible(
      find.text('TODAY'),
      -300,
      scrollable: mainScroll,
    );
    await tester.tap(find.text('TOMORROW'));
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text("Your tomorrow's horoscope"),
      250,
      scrollable: mainScroll,
    );
    expect(find.text("Your tomorrow's horoscope"), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
