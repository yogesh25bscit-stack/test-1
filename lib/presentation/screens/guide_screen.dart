import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../routes/app_routes.dart';
import '../controllers/breachly_controller.dart';
import '../widgets/section_header.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final checklistTips =
        controller.tips.where((t) => t.isChecklistItem).toList();
    final advisoryTips =
        controller.tips.where((t) => !t.isChecklistItem).toList();
    final progress = controller.checklistTotal == 0
        ? 0.0
        : controller.checklistCompleted / controller.checklistTotal;
    final percent = (progress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Defense Guide'),
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.verified_user_rounded,
                        color: AppColors.lightBlue,
                        size: 24,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Hygiene Progress',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: const TextStyle(
                          color: AppColors.lightBlue,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${controller.checklistCompleted} of ${controller.checklistTotal} essential protections enabled',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(210),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      color: AppColors.lightBlue,
                      backgroundColor: AppColors.white.withAlpha(42),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Card(
              color: isLight
                  ? AppColors.lightBlueSoft
                  : AppColors.darkSurfaceElevated,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.awareness),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isLight
                              ? AppColors.navy
                              : AppColors.lightBlue.withAlpha(42),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.school_outlined,
                          color: isLight
                              ? AppColors.white
                              : AppColors.lightBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Learn: Data Breach Awareness',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              'Plain-language guide on causes, effects & prevention',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: isLight ? AppColors.navy : AppColors.lightBlue,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.legalAwareness),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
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
                          Icons.balance_rounded,
                          color: isLight ? AppColors.navy : AppColors.lightBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Legal Awareness (India)',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              'DPDP Act 2023, privacy rights & official references',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: isLight
                            ? AppColors.lightBlueDeep
                            : AppColors.lightBlue,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.responseGuide),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.riskHigh.withAlpha(24),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.health_and_safety_outlined,
                          color: AppColors.riskHigh,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Incident Response Guide',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              'Step-by-step plan when your data is exposed',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: isLight
                            ? AppColors.lightBlueDeep
                            : AppColors.lightBlue,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(
              title: 'Action Checklist',
              subtitle: 'Tap each step once you have completed it',
            ),
            const SizedBox(height: 10),
            for (final tip in checklistTips) ...[
              Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: controller.completedChecklistIds.contains(tip.id),
                  onChanged: (_) => controller.toggleChecklistItem(tip.id),
                  activeColor: isLight ? AppColors.navy : AppColors.lightBlue,
                  checkColor: isLight ? AppColors.white : AppColors.navyDeep,
                  title: Text(
                    tip.title,
                    style: theme.textTheme.titleSmall,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      tip.description,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  secondary: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isLight
                          ? AppColors.lightBlueSoft
                          : AppColors.navySoft.withAlpha(140),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      tip.category,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isLight ? AppColors.navy : AppColors.lightBlue,
                      ),
                    ),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (advisoryTips.isNotEmpty) ...[
              const SizedBox(height: 14),
              const SectionHeader(
                title: 'Phishing & Alert Tips',
                subtitle: 'How to spot fake breach notifications',
              ),
              const SizedBox(height: 10),
              for (final tip in advisoryTips) ...[
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isLight
                            ? AppColors.lightBlueSoft
                            : AppColors.navySoft.withAlpha(150),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.tips_and_updates_outlined,
                        color: isLight ? AppColors.navy : AppColors.lightBlue,
                      ),
                    ),
                    title: Text(tip.title, style: theme.textTheme.titleSmall),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        tip.description,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
