import 'package:breachly/app.dart';
import 'package:breachly/core/constants/app_constants.dart';
import 'package:breachly/presentation/screens/onboarding_screen.dart';
import 'package:breachly/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpPastSplash(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 2500));
  await tester.pumpAndSettle();
}

Future<void> _enterDashboard(WidgetTester tester) async {
  await _pumpPastSplash(tester);
  if (find.byType(OnboardingScreen).evaluate().isNotEmpty) {
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('Splash screen displays BREACHLY logo and tagline',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await _pumpPastSplash(tester);
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
  });

  testWidgets('Tapping splash screen skips smoothly to onboarding',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.byType(SplashScreen));
    await tester.pumpAndSettle();

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
  });

  testWidgets('Onboarding Next advances slides and Get Started opens dashboard',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _pumpPastSplash(tester);

    expect(find.text('WELCOME TO BREACHLY'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('BREACH LOOKUP'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('PRIVACY FIRST'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('DEFENSE GUIDE'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('Security Readiness'), findsOneWidget);
  });

  testWidgets('Onboarding Skip navigates straight to dashboard',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _pumpPastSplash(tester);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('Security Readiness'), findsOneWidget);
  });

  testWidgets('BREACHLY shell renders navy dashboard and bottom nav on phone',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    expect(find.text('BREACHLY'), findsOneWidget);
    expect(find.text('Security Readiness'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Explore Features'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Explore Features'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Recent Activities'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Recent Activities'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Cybersecurity Tips'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Cybersecurity Tips'), findsOneWidget);
  });

  testWidgets('Dashboard search filters content and launches email lookup',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.enterText(
      find.byType(TextField).first,
      'alex.demo@example.com',
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Run breach lookup for "alex.demo@example.com"'),
      findsOneWidget,
    );

    await tester.tap(
      find.text('Run breach lookup for "alex.demo@example.com"'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Security Check'), findsOneWidget);
    expect(find.text('2 breach matches found'), findsOneWidget);
  });

  testWidgets('BREACHLY switches to NavigationRail on tablet width',
      (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Check tab displays lookup and password strength checker',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    expect(find.text('Security Check'), findsOneWidget);
    expect(find.text('Email or Domain Lookup'), findsOneWidget);
    expect(find.text('Password Strength Checker'), findsOneWidget);
  });

  testWidgets('Tapping demo chip runs breach check and displays match',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Try exposed demo'));
    await tester.pumpAndSettle();

    expect(find.text('2 breach matches found'), findsOneWidget);
    expect(find.byIcon(Icons.gpp_maybe_outlined), findsWidgets);
  });

  testWidgets('Data Breach Awareness opens from dashboard and filters topics',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Data Breach Awareness'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Data Breach Awareness'));
    await tester.pumpAndSettle();

    expect(
      find.text('Understand data breaches in plain English'),
      findsOneWidget,
    );
    expect(find.text('Real-Life Example'), findsOneWidget);

    await tester.tap(find.text('Causes'));
    await tester.pumpAndSettle();
    expect(find.text('Common Causes'), findsOneWidget);
    expect(find.text('Weak or reused passwords'), findsOneWidget);
  });

  testWidgets('Types of Data Breaches opens, filters, and shows detail sheet',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Types of Data Breaches'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Types of Data Breaches'));
    await tester.pumpAndSettle();

    expect(
      find.text('Know the different kinds of breaches'),
      findsOneWidget,
    );
    expect(find.text('Password Leaks'), findsOneWidget);

    await tester.tap(find.text('Password Leaks'));
    await tester.pumpAndSettle();

    expect(find.text('What to do right away'), findsOneWidget);
    expect(find.text('Check My Email Exposure'), findsOneWidget);
  });

  testWidgets('Legal Awareness opens from dashboard and filters sections',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Legal Awareness (India)'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Legal Awareness (India)'));
    await tester.pumpAndSettle();

    expect(
      find.text('Know your data rights under Indian law'),
      findsOneWidget,
    );
    expect(find.text('Cyber Fraud Helpline: 1930'), findsOneWidget);

    await tester.tap(find.text('Privacy Rights'));
    await tester.pumpAndSettle();
    expect(find.text('Right to Access Your Information'), findsOneWidget);
    expect(find.text('Right to Correction & Erasure'), findsOneWidget);
  });

  testWidgets('Response Guide opens from dashboard and tracks progress',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Response Guide'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Response Guide'));
    await tester.pumpAndSettle();

    expect(find.text('Data exposed? Follow these steps'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);

    await tester.tap(find.text('Mark step done').first);
    await tester.pumpAndSettle();

    expect(find.text('13%'), findsOneWidget);
  });

  testWidgets('Response Checklist opens and tracks custom tasks',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Response Checklist'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Response Checklist'));
    await tester.pumpAndSettle();

    expect(find.text('SAVED LOCALLY'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);

    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.pumpAndSettle();
    expect(find.text('13%'), findsOneWidget);
  });

  testWidgets('Risk Assessment opens from dashboard and displays scale',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Risk Assessment'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Risk Assessment'));
    await tester.pumpAndSettle();

    expect(find.text('How exposed are your habits?'), findsOneWidget);
    expect(find.text('Transparent Scoring Scale'), findsOneWidget);
    expect(find.text('Low: 0–24%'), findsOneWidget);
    expect(find.text('Critical: 75–100%'), findsOneWidget);
  });

  testWidgets('Action Plan opens from dashboard and adds item to checklist',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Personalized Action Plan'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Personalized Action Plan'));
    await tester.pumpAndSettle();

    expect(find.text('Prioritized Actions'), findsOneWidget);
    expect(find.text('Add to Checklist'), findsWidgets);

    await tester.tap(find.text('Add to Checklist').first);
    await tester.pumpAndSettle();

    expect(find.text('Added to Checklist'), findsOneWidget);
  });

  testWidgets('Learning Center opens and marks a module as read',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Learning Center'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Learning Center'));
    await tester.pumpAndSettle();

    expect(find.text('Stay safe everywhere online'), findsOneWidget);
    expect(find.text('0/5'), findsOneWidget);

    await tester.tap(find.text('Mark as read'));
    await tester.pumpAndSettle();
    expect(find.text('1/5'), findsOneWidget);
  });

  testWidgets('Real-World Scenarios evaluates choices with explanations',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Real-World Scenarios'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Real-World Scenarios'));
    await tester.pumpAndSettle();

    expect(find.text('What would you do?'), findsOneWidget);
    expect(find.text('Urgent Bank KYC SMS'), findsOneWidget);

    await tester.tap(
      find.text(
        'Ignore the link and check directly inside your official bank app',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Safe Action'), findsOneWidget);
    expect(find.text('1/5 safe'), findsOneWidget);
  });

  testWidgets('Cybersecurity Quiz opens from dashboard with 50-question bank',
      (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    await _enterDashboard(tester);

    await tester.scrollUntilVisible(
      find.text('Cybersecurity Quiz (50 Qs)'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Cybersecurity Quiz (50 Qs)'));
    await tester.pumpAndSettle();

    expect(find.text('50-QUESTION BANK'), findsOneWidget);
    expect(find.text('Quick 10'), findsOneWidget);
    expect(find.text('Full 50 Challenge'), findsOneWidget);
  });
}
