import 'package:breachly/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BREACHLY shell renders navigation and dashboard',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());

    expect(find.text('BREACHLY'), findsOneWidget);
    expect(find.text('Security Readiness'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Check'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Tapping Check tab shows lookup and password analyzer',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());

    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    expect(find.text('Security Check'), findsOneWidget);
    expect(find.text('Email or Domain Lookup'), findsOneWidget);
    expect(find.text('On-Device Password Analyzer'), findsOneWidget);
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
