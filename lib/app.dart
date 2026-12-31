import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'presentation/controllers/breachly_controller.dart';
import 'presentation/screens/check_screen.dart';
import 'presentation/screens/dashboard_screen.dart';
import 'presentation/screens/guide_screen.dart';
import 'presentation/screens/history_screen.dart';
import 'presentation/screens/settings_screen.dart';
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
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? BreachlyController();
  }

  @override
  void dispose() {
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
            AppRoutes.home: (_) => _BreachlyShell(controller: _controller),
            AppRoutes.settings: (_) => SettingsScreen(controller: _controller),
          },
          initialRoute: AppRoutes.home,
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
    final screens = [
      DashboardScreen(controller: controller),
      CheckScreen(controller: controller),
      HistoryScreen(controller: controller),
      GuideScreen(controller: controller),
    ];

    return Scaffold(
      body: IndexedStack(
        index: controller.selectedTab,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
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
    );
  }
}
