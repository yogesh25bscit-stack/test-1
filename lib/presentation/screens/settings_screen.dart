import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../routes/app_routes.dart';
import '../controllers/breachly_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: ResponsiveContainer(
            maxWidth: 760,
            child: ListView(
              padding: padding,
              children: [
                _SectionLabel(label: 'Appearance', isLight: isLight),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Theme Mode', style: theme.textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text(
                          'Switch between crisp light blue, deep navy dark, or match your phone.',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<ThemeMode>(
                            segments: const [
                              ButtonSegment(
                                value: ThemeMode.system,
                                label: Text('System'),
                                icon: Icon(Icons.brightness_auto_outlined),
                              ),
                              ButtonSegment(
                                value: ThemeMode.light,
                                label: Text('Light'),
                                icon: Icon(Icons.light_mode_outlined),
                              ),
                              ButtonSegment(
                                value: ThemeMode.dark,
                                label: Text('Dark'),
                                icon: Icon(Icons.dark_mode_outlined),
                              ),
                            ],
                            selected: {controller.themeMode},
                            onSelectionChanged: (selection) {
                              controller.setThemeMode(selection.first);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _SectionLabel(label: 'Data & Privacy', isLight: isLight),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: _SettingsIcon(
                          icon: Icons.lock_outline_rounded,
                          isLight: isLight,
                        ),
                        title: const Text(
                          'Local-only analysis',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: const Text(
                          'No passwords or emails leave this device in this build.',
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: _SettingsIcon(
                          icon: Icons.restart_alt_rounded,
                          isLight: isLight,
                        ),
                        title: const Text(
                          'Reset demo data',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: const Text(
                          'Restore sample history and checklist defaults.',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          controller.resetDemoData();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Demo data restored.'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                _SectionLabel(label: 'About', isLight: isLight),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: _SettingsIcon(
                          icon: Icons.shield_outlined,
                          isLight: isLight,
                        ),
                        title: const Text(
                          AppConstants.appName,
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text(AppConstants.appTagline),
                      ),
                      const Divider(height: 1),
                      const ListTile(
                        title: Text('Version'),
                        trailing: Text(
                          AppConstants.appVersion,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const Divider(height: 1),
                      const ListTile(
                        title: Text('Application ID'),
                        trailing: Text(
                          AppConstants.packageId,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: _SettingsIcon(
                          icon: Icons.auto_awesome_outlined,
                          isLight: isLight,
                        ),
                        title: const Text(
                          'Replay onboarding tour',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: const Text(
                          'View the BREACHLY introduction screens again.',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          controller.resetOnboarding();
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            AppRoutes.onboarding,
                            (route) => false,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.label,
    required this.isLight,
  });

  final String label;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
          color: isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
        ),
      ),
    );
  }
}

class _SettingsIcon extends StatelessWidget {
  const _SettingsIcon({
    required this.icon,
    required this.isLight,
  });

  final IconData icon;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: isLight
            ? AppColors.lightBlueSoft
            : AppColors.navySoft.withAlpha(150),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(
        icon,
        size: 20,
        color: isLight ? AppColors.navy : AppColors.lightBlue,
      ),
    );
  }
}
