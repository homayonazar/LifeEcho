import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:life_echo/main.dart';

void main() {
  testWidgets('LifeEcho adds a day and compares days', (WidgetTester tester) async {
    await tester.pumpWidget(const LifeEchoApp());

    expect(find.text('LifeEcho • Daily Log'), findsOneWidget);
    expect(find.text('Day 1'), findsOneWidget);
    expect(find.text('Day 2'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('New Log (Day 3)'), findsOneWidget);

    await tester.tap(find.text('Save Day'));
    await tester.pumpAndSettle();
    expect(find.text('Day 3'), findsOneWidget);

    await tester.tap(find.text('Compare'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Echo Score by Day'), findsOneWidget);
    expect(find.text('Comparison Table'), findsOneWidget);
  });
}
