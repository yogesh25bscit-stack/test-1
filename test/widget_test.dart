import 'package:breachly/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BREACHLY shell renders navy dashboard and bottom nav on phone',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const BreachlyApp());

    expect(find.text('BREACHLY'), findsOneWidget);
    expect(find.text('Security Readiness'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('Quick Actions'), findsOneWidget);
  });

  testWidgets('BREACHLY switches to NavigationRail on tablet width',
      (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const BreachlyApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Check tab displays lookup and password strength checker',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());

    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    expect(find.text('Security Check'), findsOneWidget);
    expect(find.text('Email or Domain Lookup'), findsOneWidget);
    expect(find.text('Password Strength Checker'), findsOneWidget);
  });

  testWidgets('Tapping demo chip runs breach check and displays match',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());

    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Try exposed demo'));
    await tester.pumpAndSettle();

    expect(find.text('2 breach matches found'), findsOneWidget);
    expect(find.byIcon(Icons.gpp_maybe_outlined), findsWidgets);
  });
}
