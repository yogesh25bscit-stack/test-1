import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/responsive.dart';
import 'presentation/controllers/breachly_controller.dart';
import 'presentation/controllers/checklist_controller.dart';
import 'presentation/screens/action_plan_screen.dart';
import 'presentation/screens/awareness_screen.dart';
import 'presentation/screens/breach_types_screen.dart';
import 'presentation/screens/check_screen.dart';
import 'presentation/screens/dashboard_screen.dart';
import 'presentation/screens/guide_screen.dart';
import 'presentation/screens/history_screen.dart';
import 'presentation/screens/learning_center_screen.dart';
import 'presentation/screens/legal_awareness_screen.dart';
import 'presentation/screens/onboarding_screen.dart';
import 'presentation/screens/quiz_screen.dart';
import 'presentation/screens/response_checklist_screen.dart';
import 'presentation/screens/response_guide_screen.dart';
import 'presentation/screens/risk_assessment_screen.dart';
import 'presentation/screens/scenarios_screen.dart';
import 'presentation/screens/settings_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'routes/app_routes.dart';

class BreachlyApp extends StatefulWidget {
  const BreachlyApp({
    super.key,
    this.controller,
  });

  final BreachlyController? controller;

  @override
  State<BreachlyApp> createState() => _BreachlyAppState();
}

class _BreachlyAppState extends State<BreachlyApp> {
  late final BreachlyController _controller;
  late final ChecklistController _checklistController;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? BreachlyController();
    _checklistController = ChecklistController();
  }

  @override
  void dispose() {
    _checklistController.dispose();
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.themeMode,
          routes: {
            AppRoutes.splash: (_) => SplashScreen(
                  nextPageBuilder: (_) => _controller.hasSeenOnboarding
                      ? _BreachlyShell(controller: _controller)
                      : OnboardingScreen(
                          onFinished: _controller.completeOnboarding,
                          destinationBuilder: (_) =>
                              _BreachlyShell(controller: _controller),
                        ),
                ),
            AppRoutes.onboarding: (_) => OnboardingScreen(
                  onFinished: _controller.completeOnboarding,
                  destinationBuilder: (_) =>
                      _BreachlyShell(controller: _controller),
                ),
            AppRoutes.home: (_) => _BreachlyShell(controller: _controller),
            AppRoutes.awareness: (context) => AwarenessScreen(
                  onOpenCheck: () {
                    _controller.setTab(1);
                    Navigator.of(context).pop();
                  },
                  onOpenGuide: () {
                    _controller.setTab(3);
                    Navigator.of(context).pop();
                  },
                ),
            AppRoutes.breachTypes: (context) => BreachTypesScreen(
                  onOpenCheck: () {
                    _controller.setTab(1);
                    Navigator.of(context).pop();
                  },
                ),
            AppRoutes.legalAwareness: (_) => const LegalAwarenessScreen(),
            AppRoutes.responseGuide: (context) => ResponseGuideScreen(
                  onOpenCheck: () {
                    _controller.setTab(1);
                    Navigator.of(context).pop();
                  },
                ),
            AppRoutes.responseChecklist: (_) => ResponseChecklistScreen(
                  controller: _checklistController,
                ),
            AppRoutes.riskAssessment: (context) => RiskAssessmentScreen(
                  onEvaluated: _controller.setLastRiskEvaluation,
                  onOpenActionPlan: () => Navigator.of(context)
                      .pushNamed(AppRoutes.actionPlan),
                  onOpenResponseGuide: () => Navigator.of(context)
                      .pushReplacementNamed(AppRoutes.responseGuide),
                  onOpenChecklist: () => Navigator.of(context)
                      .pushReplacementNamed(AppRoutes.responseChecklist),
                ),
            AppRoutes.actionPlan: (context) => ActionPlanScreen(
                  evaluation: _controller.lastRiskEvaluation,
                  checklistController: _checklistController,
                  onOpenChecklist: () => Navigator.of(context)
                      .pushNamed(AppRoutes.responseChecklist),
                  onOpenAssessment: () => Navigator.of(context)
                      .pushNamed(AppRoutes.riskAssessment),
                ),
            AppRoutes.learningCenter: (_) => const LearningCenterScreen(),
            AppRoutes.scenarios: (_) => const ScenariosScreen(),
            AppRoutes.quiz: (_) => const QuizScreen(),
            AppRoutes.settings: (_) => SettingsScreen(controller: _controller),
          },
          initialRoute: AppRoutes.splash,
        );
      },
    );
  }
}

class _BreachlyShell extends StatelessWidget {
  const _BreachlyShell({required this.controller});

  final BreachlyController controller;

  @override
  Widget build(BuildContext context) {
    final useRail = Responsive.useRail(context);
    final screens = [
      DashboardScreen(controller: controller),
      CheckScreen(controller: controller),
      HistoryScreen(controller: controller),
      GuideScreen(controller: controller),
    ];

    final content = IndexedStack(
      index: controller.selectedTab,
      children: screens,
    );

    if (useRail) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: controller.selectedTab,
              onDestinationSelected: controller.setTab,
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 20),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.lightBlue.withAlpha(42),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.lightBlue.withAlpha(120),
                    ),
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    color: AppColors.lightBlue,
                  ),
                ),
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard_rounded),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.radar_outlined),
                  selectedIcon: Icon(Icons.radar_rounded),
                  label: Text('Check'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.history_outlined),
                  selectedIcon: Icon(Icons.history_rounded),
                  label: Text('History'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book_rounded),
                  label: Text('Guide'),
                ),
              ],
            ),
            Expanded(child: content),
          ],
        ),
      );
    }

    return Scaffold(
      body: content,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: controller.selectedTab,
          onDestinationSelected: controller.setTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.radar_outlined),
              selectedIcon: Icon(Icons.radar_rounded),
              label: 'Check',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history_rounded),
              label: 'History',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Guide',
            ),
          ],
        ),
      ),
    );
  }
}
