import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/learning_module.dart';
import '../../data/services/learning_center_service.dart';
import '../widgets/section_header.dart';

class LearningCenterScreen extends StatefulWidget {
  const LearningCenterScreen({super.key});

  @override
  State<LearningCenterScreen> createState() => _LearningCenterScreenState();
}

class _LearningCenterScreenState extends State<LearningCenterScreen> {
  final LearningCenterService _service = LearningCenterService();
  final Set<String> _completedIds = {};
  LearningCategory? _selectedCategory;

  IconData _iconForCategory(LearningCategory category) {
    switch (category) {
      case LearningCategory.passwords:
        return Icons.password_rounded;
      case LearningCategory.phishing:
        return Icons.phishing_rounded;
      case LearningCategory.banking:
        return Icons.account_balance_outlined;
      case LearningCategory.socialMedia:
        return Icons.public_rounded;
      case LearningCategory.mobile:
        return Icons.phone_android_rounded;
    }
  }

  void _toggleComplete(String id) {
    setState(() {
      if (!_completedIds.add(id)) {
        _completedIds.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final allModules = _service.allModules;
    final total = allModules.length;
    final completed = _completedIds.length;
    final progress = total == 0 ? 0.0 : completed / total;

    final modules = _selectedCategory == null
        ? allModules
        : _service.byCategory(_selectedCategory!);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Center'),
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            // Hero Progress Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.navy.withAlpha(48),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white.withAlpha(24),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: AppColors.lightBlue.withAlpha(95),
                          ),
                        ),
                        child: const Text(
                          'CYBERSECURITY ESSENTIALS',
                          style: TextStyle(
                            color: AppColors.lightBlueSoft,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '$completed/$total',
                        style: const TextStyle(
                          color: AppColors.lightBlue,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Stay safe everywhere online',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Practical guides on passwords, phishing, online banking, social media privacy, and mobile security.',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(215),
                      fontSize: 13.5,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      color: AppColors.lightBlue,
                      backgroundColor: AppColors.white.withAlpha(42),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Category Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  FilterChip(
                    label: Text('All ($total)'),
                    selected: _selectedCategory == null,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = null),
                  ),
                  const SizedBox(width: 8),
                  for (final category in LearningCategory.values) ...[
                    FilterChip(
                      label: Text(category.label),
                      selected: _selectedCategory == category,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 18),

            const SectionHeader(
              title: 'Security Modules',
              subtitle: 'Tap any topic to read Do\'s and Don\'ts',
            ),
            const SizedBox(height: 10),

            for (var i = 0; i < modules.length; i++) ...[
              _LearningModuleCard(
                module: modules[i],
                icon: _iconForCategory(modules[i].category),
                isCompleted: _completedIds.contains(modules[i].id),
                initiallyExpanded: i == 0 && _selectedCategory == null,
                isLight: isLight,
                onToggleComplete: () => _toggleComplete(modules[i].id),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _LearningModuleCard extends StatelessWidget {
  const _LearningModuleCard({
    required this.module,
    required this.icon,
    required this.isCompleted,
    required this.initiallyExpanded,
    required this.isLight,
    required this.onToggleComplete,
  });

  final LearningModule module;
  final IconData icon;
  final bool isCompleted;
  final bool initiallyExpanded;
  final bool isLight;
  final VoidCallback onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isCompleted
                  ? AppColors.riskSafe.withAlpha(28)
                  : (isLight
                      ? AppColors.lightBlueSoft
                      : AppColors.navySoft.withAlpha(150)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isCompleted ? Icons.check_circle_rounded : icon,
              color: isCompleted
                  ? AppColors.riskSafe
                  : (isLight ? AppColors.navy : AppColors.lightBlue),
              size: 22,
            ),
          ),
          title: Text(module.title, style: theme.textTheme.titleSmall),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              '${module.category.label} · ${module.readMinutes} min read',
              style: theme.textTheme.labelSmall,
            ),
          ),
          children: [
            const Divider(height: 1),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(module.summary, style: theme.textTheme.bodyMedium),
            ),
            const SizedBox(height: 12),
            _ChecklistBlock(
              title: 'Do',
              items: module.doList,
              icon: Icons.check_circle_rounded,
              color: AppColors.riskSafe,
            ),
            const SizedBox(height: 10),
            _ChecklistBlock(
              title: 'Don\'t',
              items: module.dontList,
              icon: Icons.cancel_outlined,
              color: AppColors.riskHigh,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton.icon(
                onPressed: onToggleComplete,
                icon: Icon(
                  isCompleted
                      ? Icons.undo_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 18,
                ),
                label: Text(isCompleted ? 'Completed' : 'Mark as read'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChecklistBlock extends StatelessWidget {
  const _ChecklistBlock({
    required this.title,
    required this.items,
    required this.icon,
    required this.color,
  });

  final String title;
  final List<String> items;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withAlpha(70)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(color: color),
          ),
          const SizedBox(height: 6),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 16, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
