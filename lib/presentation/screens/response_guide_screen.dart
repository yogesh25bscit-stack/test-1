import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/response_step.dart';
import '../../data/services/response_guide_service.dart';
import '../widgets/section_header.dart';

class ResponseGuideScreen extends StatefulWidget {
  const ResponseGuideScreen({
    super.key,
    required this.onOpenCheck,
  });

  final VoidCallback onOpenCheck;

  @override
  State<ResponseGuideScreen> createState() => _ResponseGuideScreenState();
}

class _ResponseGuideScreenState extends State<ResponseGuideScreen> {
  final ResponseGuideService _service = ResponseGuideService();
  final Set<String> _completedStepIds = {};
  ResponseUrgency? _selectedUrgency;

  Color _accentForUrgency(ResponseUrgency urgency) {
    switch (urgency) {
      case ResponseUrgency.immediate:
        return AppColors.riskHigh;
      case ResponseUrgency.within24Hours:
        return AppColors.riskMedium;
      case ResponseUrgency.followUp:
        return AppColors.lightBlueDeep;
    }
  }

  Future<void> _copyText(String value, String label) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied to clipboard')),
    );
  }

  void _toggleStep(String id) {
    setState(() {
      if (!_completedStepIds.add(id)) {
        _completedStepIds.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final allSteps = _service.allSteps;
    final total = allSteps.length;
    final completed = _completedStepIds.length;
    final progress = total == 0 ? 0.0 : completed / total;
    final percent = (progress * 100).round();

    final urgenciesToShow = _selectedUrgency == null
        ? ResponseUrgency.values
        : [_selectedUrgency!];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Incident Response Guide'),
        actions: [
          if (_completedStepIds.isNotEmpty)
            IconButton(
              tooltip: 'Reset progress',
              onPressed: () => setState(() => _completedStepIds.clear()),
              icon: const Icon(Icons.restart_alt_rounded),
            ),
        ],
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
                          'STEP-BY-STEP RECOVERY',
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
                        '$percent%',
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
                    'Data exposed? Follow these steps',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Check off each action as you go. $completed of $total steps completed.',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(215),
                      fontSize: 13.5,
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

            const SizedBox(height: 14),

            // Emergency Quick Actions Banner
            Card(
              color: isLight
                  ? AppColors.lightBlueSoft
                  : AppColors.darkSurfaceElevated,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.riskHigh.withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.emergency_outlined,
                        color: AppColors.riskHigh,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Active fraud? Call 1930 immediately',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'File a complaint at cybercrime.gov.in',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Copy 1930',
                      onPressed: () => _copyText('1930', 'Helpline 1930'),
                      icon: Icon(
                        Icons.copy_rounded,
                        size: 20,
                        color: isLight ? AppColors.navy : AppColors.lightBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Urgency Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  FilterChip(
                    label: Text('All Steps ($total)'),
                    selected: _selectedUrgency == null,
                    onSelected: (_) =>
                        setState(() => _selectedUrgency = null),
                  ),
                  const SizedBox(width: 8),
                  for (final urgency in ResponseUrgency.values) ...[
                    FilterChip(
                      label: Text(urgency.label),
                      selected: _selectedUrgency == urgency,
                      onSelected: (_) =>
                          setState(() => _selectedUrgency = urgency),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            for (final urgency in urgenciesToShow) ...[
              SectionHeader(
                title: urgency.label,
                subtitle: urgency.subtitle,
              ),
              const SizedBox(height: 10),
              for (final step in _service.stepsByUrgency(urgency)) ...[
                _ResponseStepCard(
                  step: step,
                  accent: _accentForUrgency(urgency),
                  isCompleted: _completedStepIds.contains(step.id),
                  isLight: isLight,
                  onToggle: () => _toggleStep(step.id),
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 12),
            ],

            // Bottom Action
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Start with a quick check',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Verify whether your email appears in the local breach catalog or test a new replacement password.',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: widget.onOpenCheck,
                        icon: const Icon(Icons.radar_rounded, size: 18),
                        label: const Text('Open Security Check'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResponseStepCard extends StatelessWidget {
  const _ResponseStepCard({
    required this.step,
    required this.accent,
    required this.isCompleted,
    required this.isLight,
    required this.onToggle,
  });

  final ResponseStep step;
  final Color accent;
  final bool isCompleted;
  final bool isLight;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: step.stepNumber == 1,
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.riskSafe : accent.withAlpha(26),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: isCompleted
                      ? AppColors.riskSafe
                      : accent.withAlpha(90),
                ),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check_rounded,
                      color: AppColors.white,
                      size: 20,
                    )
                  : Text(
                      '${step.stepNumber}',
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
            ),
          ),
          title: Text(
            step.title,
            style: theme.textTheme.titleSmall?.copyWith(
              decoration: isCompleted ? TextDecoration.lineThrough : null,
              color: isCompleted ? theme.colorScheme.onSurfaceVariant : null,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              step.summary,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          children: [
            const Divider(height: 1),
            const SizedBox(height: 12),
            for (final action in step.actions)
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.arrow_right_rounded,
                      size: 18,
                      color: isLight
                          ? AppColors.lightBlueDeep
                          : AppColors.lightBlue,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(action, style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isLight
                    ? AppColors.lightBlueSoft
                    : AppColors.darkSurfaceElevated,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 17,
                    color:
                        isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step.tip,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton.icon(
                onPressed: onToggle,
                icon: Icon(
                  isCompleted
                      ? Icons.undo_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 18,
                ),
                label: Text(
                  isCompleted ? 'Mark incomplete' : 'Mark step done',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
