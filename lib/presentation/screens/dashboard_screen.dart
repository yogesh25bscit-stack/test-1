import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../routes/app_routes.dart';
import '../controllers/breachly_controller.dart';
import '../widgets/breach_card.dart';
import '../widgets/score_gauge_card.dart';
import '../widgets/section_header.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final breaches = controller.recentBreaches;
    final padding = Responsive.pagePadding(context);
    final isWide = Responsive.isWide(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.lightBlue.withAlpha(42),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: AppColors.lightBlue.withAlpha(120),
                ),
              ),
              child: const Icon(
                Icons.shield_outlined,
                color: AppColors.lightBlue,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppConstants.appName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: AppColors.white,
                  ),
                ),
                Text(
                  'Cyber Protection Hub',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.lightBlueSoft,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            ScoreGaugeCard(
              score: controller.securityScore,
              checklistCompleted: controller.checklistCompleted,
              checklistTotal: controller.checklistTotal,
              exposedChecks: controller.exposedChecksCount,
              onQuickCheck: () => controller.setTab(1),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: isLight
                    ? AppColors.lightBlueSoft
                    : AppColors.darkSurfaceElevated,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isLight
                      ? AppColors.lightBlueBorder
                      : AppColors.darkBorder,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.offline_pin_rounded,
                    size: 18,
                    color: isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppConstants.demoNotice,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isLight
                            ? AppColors.navy
                            : AppColors.lightBlueSoft,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    icon: Icons.manage_search_rounded,
                    label: 'Checks Run',
                    value: '${controller.history.length}',
                    accent: isLight
                        ? AppColors.lightBlueDeep
                        : AppColors.lightBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricTile(
                    icon: Icons.gpp_maybe_outlined,
                    label: 'Exposed',
                    value: '${controller.exposedChecksCount}',
                    accent: controller.exposedChecksCount > 0
                        ? AppColors.riskHigh
                        : AppColors.riskSafe,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricTile(
                    icon: Icons.task_alt_rounded,
                    label: 'Checklist',
                    value:
                        '${controller.checklistCompleted}/${controller.checklistTotal}',
                    accent: AppColors.riskSafe,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const SectionHeader(
              title: 'Quick Actions',
              subtitle: 'Simple tools to protect your accounts',
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.alternate_email_rounded,
                    title: 'Check Email',
                    onTap: () => controller.setTab(1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.password_rounded,
                    title: 'Password Test',
                    onTap: () => controller.setTab(1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionTile(
                    icon: Icons.checklist_rtl_rounded,
                    title: 'Safety Guide',
                    onTap: () => controller.setTab(3),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Recent Breach Feed',
              subtitle: 'Tap any alert to view exposed data & guidance',
              actionLabel: 'Check yours',
              onAction: () => controller.setTab(1),
            ),
            const SizedBox(height: 10),
            if (isWide)
              LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 12.0;
                  final cardWidth = (constraints.maxWidth - spacing) / 2;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final breach in breaches)
                        SizedBox(
                          width: cardWidth,
                          child: BreachCard(breach: breach),
                        ),
                    ],
                  );
                },
              )
            else
              for (final breach in breaches) ...[
                BreachCard(breach: breach),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: accent.withAlpha(28),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 19, color: accent),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isLight
                      ? AppColors.lightBlueSoft
                      : AppColors.navySoft.withAlpha(150),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: isLight ? AppColors.navy : AppColors.lightBlue,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
