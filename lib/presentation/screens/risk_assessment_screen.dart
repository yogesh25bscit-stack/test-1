import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/risk_assessment.dart';
import '../../data/services/risk_assessment_service.dart';
import '../widgets/risk_badge.dart';
import '../widgets/section_header.dart';

class RiskAssessmentScreen extends StatefulWidget {
  const RiskAssessmentScreen({
    super.key,
    required this.onOpenResponseGuide,
    required this.onOpenChecklist,
    this.onEvaluated,
    this.onOpenActionPlan,
  });

  final VoidCallback onOpenResponseGuide;
  final VoidCallback onOpenChecklist;
  final ValueChanged<RiskEvaluation>? onEvaluated;
  final VoidCallback? onOpenActionPlan;

  @override
  State<RiskAssessmentScreen> createState() => _RiskAssessmentScreenState();
}

class _RiskAssessmentScreenState extends State<RiskAssessmentScreen> {
  final RiskAssessmentService _service = RiskAssessmentService();
  final Map<String, int> _answers = {};
  RiskEvaluation? _evaluation;

  Color _colorForLevel(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return AppColors.riskSafe;
      case RiskLevel.moderate:
        return AppColors.riskMedium;
      case RiskLevel.high:
        return AppColors.riskHigh;
      case RiskLevel.criticalAttention:
        return AppColors.riskCritical;
    }
  }

  IconData _iconForLevel(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return Icons.verified_user_outlined;
      case RiskLevel.moderate:
        return Icons.warning_amber_rounded;
      case RiskLevel.high:
        return Icons.gpp_maybe_outlined;
      case RiskLevel.criticalAttention:
        return Icons.dangerous_outlined;
    }
  }

  void _evaluate() {
    final result = _service.evaluate(_answers);
    widget.onEvaluated?.call(result);
    setState(() {
      _evaluation = result;
    });
  }

  void _retake() {
    setState(() {
      _answers.clear();
      _evaluation = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final questions = _service.questions;
    final allAnswered = _answers.length == questions.length;
    final progress =
        questions.isEmpty ? 0.0 : _answers.length / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Risk Assessment'),
        actions: [
          if (_answers.isNotEmpty || _evaluation != null)
            IconButton(
              tooltip: 'Retake assessment',
              onPressed: _retake,
              icon: const Icon(Icons.restart_alt_rounded),
            ),
        ],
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
                    child: const Text(
                      'TRANSPARENT RISK CHECK',
                      style: TextStyle(
                        color: AppColors.lightBlueSoft,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'How exposed are your habits?',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Answer ${questions.length} quick questions to get a clear Low, Moderate, High, or Critical Attention result with full scoring details.',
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
                  const SizedBox(height: 6),
                  Text(
                    '${_answers.length} of ${questions.length} answered',
                    style: TextStyle(
                      color: AppColors.lightBlueSoft.withAlpha(220),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Result Panel (when evaluated)
            if (_evaluation != null) ...[
              _EvaluationResultCard(
                evaluation: _evaluation!,
                accent: _colorForLevel(_evaluation!.level),
                icon: _iconForLevel(_evaluation!.level),
                isLight: isLight,
                onRetake: _retake,
                onOpenActionPlan: widget.onOpenActionPlan,
                onOpenResponseGuide: widget.onOpenResponseGuide,
                onOpenChecklist: widget.onOpenChecklist,
              ),
              const SizedBox(height: 20),
            ],

            // Scoring Threshold Legend
            Card(
              color: isLight
                  ? AppColors.lightBlueSoft
                  : AppColors.darkSurfaceElevated,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transparent Scoring Scale',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: isLight ? AppColors.navy : AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        RiskBadge(
                          label: 'Low: 0–24%',
                          color: AppColors.riskSafe,
                        ),
                        RiskBadge(
                          label: 'Moderate: 25–49%',
                          color: AppColors.riskMedium,
                        ),
                        RiskBadge(
                          label: 'High: 50–74%',
                          color: AppColors.riskHigh,
                        ),
                        RiskBadge(
                          label: 'Critical: 75–100%',
                          color: AppColors.riskCritical,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const SectionHeader(
              title: 'Assessment Questionnaire',
              subtitle: 'Every answer shows its risk points after evaluation',
            ),
            const SizedBox(height: 10),

            for (var i = 0; i < questions.length; i++) ...[
              _RiskQuestionCard(
                index: i + 1,
                question: questions[i],
                selectedIndex: _answers[questions[i].id],
                isLight: isLight,
                onSelect: (optionIndex) {
                  setState(() {
                    _answers[questions[i].id] = optionIndex;
                  });
                },
              ),
              const SizedBox(height: 12),
            ],

            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: allAnswered ? _evaluate : null,
                icon: const Icon(Icons.analytics_outlined),
                label: Text(
                  allAnswered
                      ? 'Evaluate My Risk'
                      : 'Answer all ${questions.length} questions to evaluate',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskQuestionCard extends StatelessWidget {
  const _RiskQuestionCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
    required this.isLight,
    required this.onSelect,
  });

  final int index;
  final RiskQuestion question;
  final int? selectedIndex;
  final bool isLight;
  final ValueChanged<int> onSelect;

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
                Text(
                  'Q$index',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: isLight
                        ? AppColors.lightBlueDeep
                        : AppColors.lightBlue,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: isLight
                        ? AppColors.iceSurface
                        : AppColors.darkSurfaceElevated,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    question.category,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(question.question, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            for (var i = 0; i < question.options.length; i++) ...[
              _OptionTile(
                option: question.options[i],
                selected: selectedIndex == i,
                isLight: isLight,
                onTap: () => onSelect(i),
              ),
              if (i < question.options.length - 1) const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.option,
    required this.selected,
    required this.isLight,
    required this.onTap,
  });

  final RiskOption option;
  final bool selected;
  final bool isLight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected
        ? (isLight ? AppColors.navy : AppColors.lightBlue)
        : (isLight ? AppColors.borderLight : AppColors.darkBorder);
    final bgColor = selected
        ? (isLight
            ? AppColors.lightBlueSoft
            : AppColors.navySoft.withAlpha(140))
        : (isLight ? AppColors.iceBackground : AppColors.darkBackground);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: selected ? 1.6 : 1),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              size: 19,
              color: selected
                  ? (isLight ? AppColors.navy : AppColors.lightBlue)
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                option.label,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EvaluationResultCard extends StatelessWidget {
  const _EvaluationResultCard({
    required this.evaluation,
    required this.accent,
    required this.icon,
    required this.isLight,
    required this.onRetake,
    required this.onOpenResponseGuide,
    required this.onOpenChecklist,
    this.onOpenActionPlan,
  });

  final RiskEvaluation evaluation;
  final Color accent;
  final IconData icon;
  final bool isLight;
  final VoidCallback onRetake;
  final VoidCallback onOpenResponseGuide;
  final VoidCallback onOpenChecklist;
  final VoidCallback? onOpenActionPlan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: accent.withAlpha(140), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accent.withAlpha(26),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: accent, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        evaluation.level.label,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: accent,
                        ),
                      ),
                      Text(
                        'Risk Score: ${evaluation.totalPoints}/${evaluation.maxPoints} pts (${evaluation.riskPercent}%)',
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(evaluation.level.summary, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: evaluation.maxPoints == 0
                    ? 0
                    : evaluation.totalPoints / evaluation.maxPoints,
                minHeight: 10,
                color: accent,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Why you got this score',
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            for (final item in evaluation.breakdown)
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: (item.selectedOption.points == 0
                                ? AppColors.riskSafe
                                : item.selectedOption.points == 1
                                    ? AppColors.riskMedium
                                    : AppColors.riskHigh)
                            .withAlpha(24),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '+${item.selectedOption.points}',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: item.selectedOption.points == 0
                              ? AppColors.riskSafe
                              : item.selectedOption.points == 1
                                  ? AppColors.riskMedium
                                  : AppColors.riskHigh,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${item.question.category}: ${item.selectedOption.reason}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Text(
              'Recommended Actions',
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 6),
            for (final rec in evaluation.recommendations)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: isLight
                          ? AppColors.lightBlueDeep
                          : AppColors.lightBlue,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(rec, style: theme.textTheme.bodySmall),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 14),
            if (onOpenActionPlan != null) ...[
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onOpenActionPlan,
                  icon: const Icon(Icons.playlist_add_check_rounded, size: 19),
                  label: const Text('View Personalized Action Plan'),
                ),
              ),
              const SizedBox(height: 10),
            ],
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onOpenResponseGuide,
                    icon: const Icon(
                      Icons.health_and_safety_outlined,
                      size: 18,
                    ),
                    label: const Text('Response Guide'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onOpenChecklist,
                    icon: const Icon(Icons.checklist_rounded, size: 18),
                    label: const Text('Checklist'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Center(
              child: TextButton.icon(
                onPressed: onRetake,
                icon: const Icon(Icons.restart_alt_rounded, size: 16),
                label: const Text('Retake Assessment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
