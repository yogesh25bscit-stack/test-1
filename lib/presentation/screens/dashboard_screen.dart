import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/validators.dart';
import '../../data/models/check_history_item.dart';
import '../../data/models/security_tip.dart';
import '../../routes/app_routes.dart';
import '../controllers/breachly_controller.dart';
import '../widgets/breach_card.dart';
import '../widgets/risk_badge.dart';
import '../widgets/score_gauge_card.dart';
import '../widgets/section_header.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _runLookupFromSearch() {
    final target = _query.trim();
    if (!Validators.isValidEmail(target) && !Validators.isValidDomain(target)) {
      return;
    }
    FocusScope.of(context).unfocus();
    widget.controller.runCheckAndNavigate(target);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final controller = widget.controller;
    final trimmedQuery = _query.trim().toLowerCase();
    final isSearching = trimmedQuery.isNotEmpty;
    final canLookupTarget = isSearching &&
        (Validators.isValidEmail(trimmedQuery) ||
            Validators.isValidDomain(trimmedQuery));

    final filteredBreaches = controller.recentBreaches.where((breach) {
      if (!isSearching) return true;
      return breach.title.toLowerCase().contains(trimmedQuery) ||
          breach.domain.toLowerCase().contains(trimmedQuery) ||
          breach.summary.toLowerCase().contains(trimmedQuery);
    }).toList();

    final filteredTips = controller.tips.where((tip) {
      if (!isSearching) return true;
      return tip.title.toLowerCase().contains(trimmedQuery) ||
          tip.category.toLowerCase().contains(trimmedQuery) ||
          tip.description.toLowerCase().contains(trimmedQuery);
    }).toList();

    final filteredActivities = controller.history.where((item) {
      if (!isSearching) return true;
      return item.target.toLowerCase().contains(trimmedQuery);
    }).toList();

    final recentActivities = filteredActivities.take(3).toList();
    final hasAnySearchHit = filteredBreaches.isNotEmpty ||
        filteredTips.isNotEmpty ||
        recentActivities.isNotEmpty;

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
            // Dashboard Search Bar
            TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
              onSubmitted: (_) {
                if (canLookupTarget) _runLookupFromSearch();
              },
              decoration: InputDecoration(
                hintText: 'Search breaches, tips, activity, or email...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: isSearching
                    ? IconButton(
                        tooltip: 'Clear search',
                        onPressed: _clearSearch,
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),

            if (canLookupTarget) ...[
              const SizedBox(height: 10),
              Card(
                color: isLight
                    ? AppColors.lightBlueSoft
                    : AppColors.darkSurfaceElevated,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: _runLookupFromSearch,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.radar_rounded,
                          color: isLight
                              ? AppColors.lightBlueDeep
                              : AppColors.lightBlue,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Run breach lookup for "${_query.trim()}"',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: isLight
                                  ? AppColors.navy
                                  : AppColors.lightBlueSoft,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 18,
                          color: isLight ? AppColors.navy : AppColors.lightBlue,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 16),

            if (!isSearching) ...[
              ScoreGaugeCard(
                score: controller.securityScore,
                checklistCompleted: controller.checklistCompleted,
                checklistTotal: controller.checklistTotal,
                exposedChecks: controller.exposedChecksCount,
                onQuickCheck: () => controller.setTab(1),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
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
                      color: isLight
                          ? AppColors.lightBlueDeep
                          : AppColors.lightBlue,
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
              const SizedBox(height: 24),
              const SectionHeader(
                title: 'Explore Features',
                subtitle: 'Direct access to every BREACHLY tool',
              ),
              const SizedBox(height: 10),
              _FeatureHubGrid(
                onBreachCheck: () => controller.setTab(1),
                onPasswordCheck: () => controller.setTab(1),
                onHistory: () => controller.setTab(2),
                onGuide: () => controller.setTab(3),
              ),
              const SizedBox(height: 12),
              Card(
                color: isLight
                    ? AppColors.navy
                    : AppColors.darkSurfaceElevated,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.awareness),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.lightBlue.withAlpha(46),
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(
                              color: AppColors.lightBlue.withAlpha(110),
                            ),
                          ),
                          child: const Icon(
                            Icons.school_outlined,
                            color: AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Data Breach Awareness',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Causes, effects, examples & quick quiz',
                                style: TextStyle(
                                  color: AppColors.lightBlueSoft.withAlpha(220),
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.lightBlue,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: isLight
                    ? AppColors.lightBlueSoft
                    : AppColors.darkSurfaceElevated,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.breachTypes),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue.withAlpha(42),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.category_outlined,
                            color: isLight
                                ? AppColors.white
                                : AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Types of Data Breaches',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: isLight
                                      ? AppColors.navy
                                      : AppColors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Password leaks, financial, identity theft & more',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: isLight
                                      ? AppColors.navyMedium
                                      : AppColors.lightBlueSoft,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: isLight ? AppColors.navy : AppColors.lightBlue,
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
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.lightBlueSoft
                                : AppColors.navySoft.withAlpha(150),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.balance_rounded,
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Legal Awareness (India)',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'DPDP Act 2023, privacy rights & official portals',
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
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.riskHigh.withAlpha(24),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.health_and_safety_outlined,
                            color: AppColors.riskHigh,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Response Guide',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Step-by-step recovery if your data is exposed',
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
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.responseChecklist),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.riskSafe.withAlpha(24),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.checklist_rtl_rounded,
                            color: AppColors.riskSafe,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Response Checklist',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Track tasks, add custom steps & save progress',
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
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.riskAssessment),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.riskMedium.withAlpha(24),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.analytics_outlined,
                            color: AppColors.riskMedium,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Risk Assessment',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Transparent Low to Critical Attention score',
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
                      Navigator.of(context).pushNamed(AppRoutes.actionPlan),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue.withAlpha(42),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.playlist_add_check_rounded,
                            color: isLight
                                ? AppColors.white
                                : AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Personalized Action Plan',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Prioritized steps connected to your checklist',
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
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.learningCenter),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.lightBlueSoft
                                : AppColors.navySoft.withAlpha(150),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.auto_stories_outlined,
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Learning Center',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Passwords, phishing, banking, social & mobile',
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
                      Navigator.of(context).pushNamed(AppRoutes.scenarios),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.lightBlueSoft
                                : AppColors.navySoft.withAlpha(150),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.quiz_outlined,
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Real-World Scenarios',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Practice decisions & learn safe vs. unsafe actions',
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
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: isLight
                    ? AppColors.lightBlueSoft
                    : AppColors.darkSurfaceElevated,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.quiz),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue.withAlpha(42),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.workspace_premium_outlined,
                            color: isLight
                                ? AppColors.white
                                : AppColors.lightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Cybersecurity Quiz (50 Qs)',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Multiple-choice test, explanations & saved scores',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: isLight
                              ? AppColors.navy
                              : AppColors.lightBlue,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            if (isSearching && !hasAnySearchHit)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 40,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'No matching items found',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try searching by breach name, domain, tip topic, or enter a full email to run a lookup.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),

            // Recent Activities Section
            if (!isSearching || recentActivities.isNotEmpty) ...[
              SectionHeader(
                title: 'Recent Activities',
                subtitle: 'Your latest email & domain checks',
                actionLabel: 'See all',
                onAction: () => controller.setTab(2),
              ),
              const SizedBox(height: 10),
              if (recentActivities.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isLight
                                ? AppColors.lightBlueSoft
                                : AppColors.darkSurfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.history_rounded,
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No recent checks yet. Run a lookup to see your activity here.',
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < recentActivities.length; i++) ...[
                        _ActivityRow(
                          item: recentActivities[i],
                          isLight: isLight,
                          onTap: () => controller.setTab(2),
                        ),
                        if (i < recentActivities.length - 1)
                          const Divider(height: 1, indent: 68),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: 24),
            ],

            // Cybersecurity Tips Section
            if (!isSearching || filteredTips.isNotEmpty) ...[
              SectionHeader(
                title: 'Cybersecurity Tips',
                subtitle: 'Practical habits to keep your data safe',
                actionLabel: 'Guide',
                onAction: () => controller.setTab(3),
              ),
              const SizedBox(height: 10),
              if (isSearching)
                for (final tip in filteredTips) ...[
                  _TipCard(
                    tip: tip,
                    isCompleted:
                        controller.completedChecklistIds.contains(tip.id),
                    isLight: isLight,
                    onTap: () => controller.setTab(3),
                  ),
                  const SizedBox(height: 10),
                ]
              else
                SizedBox(
                  height: 176,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredTips.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final tip = filteredTips[index];
                      return SizedBox(
                        width: 264,
                        child: _TipCard(
                          tip: tip,
                          isCompleted: controller.completedChecklistIds
                              .contains(tip.id),
                          isLight: isLight,
                          onTap: () => controller.setTab(3),
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 24),
            ],

            // Recent Breach Feed Section
            if (!isSearching || filteredBreaches.isNotEmpty) ...[
              SectionHeader(
                title: 'Recent Breach Feed',
                subtitle: 'Tap any alert to view exposed data & guidance',
                actionLabel: 'Check yours',
                onAction: () => controller.setTab(1),
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useTwoColumns = constraints.maxWidth >= 680;
                  if (!useTwoColumns) {
                    return Column(
                      children: [
                        for (final breach in filteredBreaches) ...[
                          BreachCard(breach: breach),
                          const SizedBox(height: 12),
                        ],
                      ],
                    );
                  }
                  const spacing = 12.0;
                  final cardWidth = (constraints.maxWidth - spacing) / 2;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final breach in filteredBreaches)
                        SizedBox(
                          width: cardWidth,
                          child: BreachCard(breach: breach),
                        ),
                    ],
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FeatureHubGrid extends StatelessWidget {
  const _FeatureHubGrid({
    required this.onBreachCheck,
    required this.onPasswordCheck,
    required this.onHistory,
    required this.onGuide,
  });

  final VoidCallback onBreachCheck;
  final VoidCallback onPasswordCheck;
  final VoidCallback onHistory;
  final VoidCallback onGuide;

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        icon: Icons.radar_rounded,
        title: 'Breach Check',
        subtitle: 'Lookup emails & domains',
        onTap: onBreachCheck,
      ),
      (
        icon: Icons.password_rounded,
        title: 'Password Test',
        subtitle: 'On-device strength meter',
        onTap: onPasswordCheck,
      ),
      (
        icon: Icons.history_rounded,
        title: 'Activity History',
        subtitle: 'Review past check logs',
        onTap: onHistory,
      ),
      (
        icon: Icons.menu_book_rounded,
        title: 'Defense Guide',
        subtitle: 'Checklist & rights tips',
        onTap: onGuide,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final columns = constraints.maxWidth >= 760 ? 4 : 2;
        final cardWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final item in items)
              SizedBox(
                width: cardWidth,
                child: _FeatureTile(
                  icon: item.icon,
                  title: item.title,
                  subtitle: item.subtitle,
                  onTap: item.onTap,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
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
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isLight
                          ? AppColors.navy
                          : AppColors.lightBlue.withAlpha(40),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      size: 20,
                      color: isLight ? AppColors.white : AppColors.lightBlue,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: theme.textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.item,
    required this.isLight,
    required this.onTap,
  });

  final CheckHistoryItem item;
  final bool isLight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highest = item.highestSeverity;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: isLight
              ? AppColors.lightBlueSoft
              : AppColors.navySoft.withAlpha(150),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          item.isEmail
              ? Icons.alternate_email_rounded
              : Icons.language_rounded,
          color: isLight ? AppColors.navy : AppColors.lightBlue,
          size: 20,
        ),
      ),
      title: Text(
        item.target,
        style: theme.textTheme.titleSmall,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${DateFormatter.dateTime(item.checkedAt)} · '
        '${item.matchedBreaches.length} match'
        '${item.matchedBreaches.length == 1 ? '' : 'es'}',
        style: theme.textTheme.bodySmall,
      ),
      trailing:
          highest != null ? RiskBadge.fromSeverity(highest) : RiskBadge.safe(),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.tip,
    required this.isCompleted,
    required this.isLight,
    required this.onTap,
  });

  final SecurityTip tip;
  final bool isCompleted;
  final bool isLight;
  final VoidCallback onTap;

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Credentials':
        return Icons.key_rounded;
      case 'Authentication':
        return Icons.phonelink_lock_rounded;
      case 'Privacy':
        return Icons.visibility_off_outlined;
      case 'Device':
        return Icons.system_security_update_good_rounded;
      default:
        return Icons.tips_and_updates_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: isLight
                          ? AppColors.lightBlueSoft
                          : AppColors.navySoft.withAlpha(150),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _iconForCategory(tip.category),
                      size: 18,
                      color: isLight ? AppColors.navy : AppColors.lightBlue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: isLight
                          ? AppColors.iceSurface
                          : AppColors.darkSurfaceElevated,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      tip.category,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isLight
                            ? AppColors.lightBlueDeep
                            : AppColors.lightBlue,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (isCompleted)
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: AppColors.riskSafe,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                tip.title,
                style: theme.textTheme.titleSmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              Text(
                tip.description,
                style: theme.textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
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
