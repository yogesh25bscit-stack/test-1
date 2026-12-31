import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/action_plan_item.dart';
import '../../data/models/risk_assessment.dart';
import '../../data/services/action_plan_service.dart';
import '../controllers/checklist_controller.dart';
import '../widgets/risk_badge.dart';
import '../widgets/section_header.dart';

class ActionPlanScreen extends StatefulWidget {
  const ActionPlanScreen({
    super.key,
    required this.evaluation,
    required this.checklistController,
    required this.onOpenChecklist,
    required this.onOpenAssessment,
  });

  final RiskEvaluation? evaluation;
  final ChecklistController checklistController;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenAssessment;

  @override
  State<ActionPlanScreen> createState() => _ActionPlanScreenState();
}

class _ActionPlanScreenState extends State<ActionPlanScreen> {
  final ActionPlanService _service = ActionPlanService();
  final Set<String> _addedPlanIds = {};
  ActionPriority? _selectedPriority;

  Color _colorForPriority(ActionPriority priority) {
    switch (priority) {
      case ActionPriority.urgent:
        return AppColors.riskHigh;
      case ActionPriority.high:
        return AppColors.riskMedium;
      case ActionPriority.routine:
        return AppColors.lightBlueDeep;
    }
  }

  Future<void> _addToChecklist(ActionPlanItem item) async {
    if (_addedPlanIds.contains(item.id)) return;
    await widget.checklistController.addCustomTask(
      item.title,
      category: item.category,
    );
    if (!mounted) return;
    setState(() => _addedPlanIds.add(item.id));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('"${item.title}" added to Response Checklist.')),
    );
  }

  Future<void> _addAllUrgent(List<ActionPlanItem> items) async {
    final urgent = items
        .where(
          (i) =>
              i.priority == ActionPriority.urgent &&
              !_addedPlanIds.contains(i.id),
        )
        .toList();
    if (urgent.isEmpty) return;

    for (final item in urgent) {
      await widget.checklistController.addCustomTask(
        item.title,
        category: item.category,
      );
      _addedPlanIds.add(item.id);
    }
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added ${urgent.length} urgent action${urgent.length == 1 ? '' : 's'} to Response Checklist.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final allItems = _service.buildFromEvaluation(widget.evaluation);
    final visibleItems = _selectedPriority == null
        ? allItems
        : allItems.where((i) => i.priority == _selectedPriority).toList();

    final urgentCount =
        allItems.where((i) => i.priority == ActionPriority.urgent).length;
    final highCount =
        allItems.where((i) => i.priority == ActionPriority.high).length;
    final pendingUrgent = allItems
        .where(
          (i) =>
              i.priority == ActionPriority.urgent &&
              !_addedPlanIds.contains(i.id),
        )
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalized Action Plan'),
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            // Hero Banner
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
                    child: Text(
                      widget.evaluation == null
                          ? 'RECOMMENDED STARTER PLAN'
                          : 'BASED ON: ${widget.evaluation!.level.label.toUpperCase()}',
                      style: const TextStyle(
                        color: AppColors.lightBlueSoft,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.evaluation == null
                        ? 'Take the assessment to personalize'
                        : '$urgentCount urgent · $highCount high-priority actions',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.evaluation == null
                        ? 'These starter steps protect your key accounts. Run Risk Assessment anytime for a tailored list.'
                        : 'Risk Score: ${widget.evaluation!.totalPoints}/${widget.evaluation!.maxPoints} pts (${widget.evaluation!.riskPercent}%). Send any action straight to your Response Checklist.',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(215),
                      fontSize: 13.5,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (pendingUrgent > 0)
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => _addAllUrgent(allItems),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.lightBlue,
                              foregroundColor: AppColors.navyDeep,
                            ),
                            icon: const Icon(Icons.playlist_add_rounded, size: 19),
                            label: Text('Add $pendingUrgent Urgent'),
                          ),
                        )
                      else
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: widget.onOpenAssessment,
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.lightBlue,
                              foregroundColor: AppColors.navyDeep,
                            ),
                            icon: const Icon(Icons.analytics_outlined, size: 19),
                            label: const Text('Run Assessment'),
                          ),
                        ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: widget.onOpenChecklist,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.white,
                          side: BorderSide(
                            color: AppColors.white.withAlpha(140),
                          ),
                        ),
                        icon: const Icon(Icons.checklist_rounded, size: 18),
                        label: const Text('Checklist'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Priority Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  FilterChip(
                    label: Text('All (${allItems.length})'),
                    selected: _selectedPriority == null,
                    onSelected: (_) => setState(() => _selectedPriority = null),
                  ),
                  const SizedBox(width: 8),
                  for (final priority in ActionPriority.values) ...[
                    FilterChip(
                      label: Text(priority.label),
                      selected: _selectedPriority == priority,
                      onSelected: (_) =>
                          setState(() => _selectedPriority = priority),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 18),

            const SectionHeader(
              title: 'Prioritized Actions',
              subtitle: 'Tap "Add to Checklist" to track locally',
            ),
            const SizedBox(height: 10),

            for (final item in visibleItems) ...[
              _ActionPlanCard(
                item: item,
                accent: _colorForPriority(item.priority),
                isAdded: _addedPlanIds.contains(item.id),
                isLight: isLight,
                onAdd: () => _addToChecklist(item),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _ActionPlanCard extends StatelessWidget {
  const _ActionPlanCard({
    required this.item,
    required this.accent,
    required this.isAdded,
    required this.isLight,
    required this.onAdd,
  });

  final ActionPlanItem item;
  final Color accent;
  final bool isAdded;
  final bool isLight;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                RiskBadge(
                  label: item.priority.label,
                  color: accent,
                  icon: item.priority == ActionPriority.urgent
                      ? Icons.priority_high_rounded
                      : Icons.flag_outlined,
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
                    item.category,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
                const Spacer(),
                if (item.riskPoints > 0)
                  Text(
                    '+${item.riskPoints} pts',
                    style: theme.textTheme.labelSmall?.copyWith(color: accent),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(item.title, style: theme.textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(item.description, style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: isAdded
                  ? OutlinedButton.icon(
                      onPressed: null,
                      icon: const Icon(
                        Icons.check_circle_rounded,
                        size: 18,
                        color: AppColors.riskSafe,
                      ),
                      label: const Text('Added to Checklist'),
                    )
                  : FilledButton.tonalIcon(
                      onPressed: onAdd,
                      icon: const Icon(Icons.add_task_rounded, size: 18),
                      label: const Text('Add to Checklist'),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
