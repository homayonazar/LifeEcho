import 'package:flutter_test/flutter_test.dart';
import 'package:life_echo/main.dart';

void main() {
  testWidgets('LifeEcho updates Daily Log state and syncs across tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const LifeEchoApp());

    expect(find.text('LifeEcho'), findsOneWidget);
    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Today Score'), findsOneWidget);
    expect(find.textContaining('Amir'), findsNothing);

    // Switch to Log tab and test interactive controls
    await tester.tap(find.text('Log'));
    await tester.pumpAndSettle();
    expect(find.text('Daily log'), findsOneWidget);
    expect(find.text('1 L'), findsOneWidget);

    // Add 250 ml water then remove 250 ml water
    await tester.tap(find.text('+ 250 ml'));
    await tester.pumpAndSettle();
    expect(find.text('1.25 L'), findsOneWidget);

    await tester.tap(find.text('- 250 ml'));
    await tester.pumpAndSettle();
    expect(find.text('1 L'), findsOneWidget);

    await tester.tap(find.text('+ 250 ml'));
    await tester.pumpAndSettle();
    expect(find.text('1.25 L'), findsOneWidget);

    // Toggle Dinner meal
    await tester.tap(find.text('+ Dinner'));
    await tester.pumpAndSettle();
    expect(find.text('Balanced meals: 3 of 3'), findsOneWidget);

    // Switch back to Home and verify water synced
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('1.25 / 2 L'), findsOneWidget);

    // Switch to Simulate and verify Selected Day (A) vs Goal (B) + Effort needed below
    await tester.tap(find.text('Simulate'));
    await tester.pumpAndSettle();
    expect(find.text('Selected Day vs Goal'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Effort needed to reach Goal'), 200);
    expect(find.text('Effort needed to reach Goal'), findsOneWidget);
    expect(find.text('Sleep 2 h more'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Small changes for tomorrow'), 200);
    expect(find.text('Small changes for tomorrow'), findsOneWidget);

    // Switch to Week tab (Tab 4) and verify complete weekly chart & table
    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();
    expect(find.text('Your week in detail'), findsOneWidget);
    expect(find.text('Complete weekly table'), findsOneWidget);
  });
}
