import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/awareness_topic.dart';
import '../../data/services/awareness_content_service.dart';
import '../../routes/app_routes.dart';
import '../widgets/section_header.dart';

class AwarenessScreen extends StatefulWidget {
  const AwarenessScreen({
    super.key,
    required this.onOpenCheck,
    required this.onOpenGuide,
  });

  final VoidCallback onOpenCheck;
  final VoidCallback onOpenGuide;

  @override
  State<AwarenessScreen> createState() => _AwarenessScreenState();
}

class _AwarenessScreenState extends State<AwarenessScreen> {
  final AwarenessContentService _service = AwarenessContentService();
  AwarenessCategory? _selectedCategory;
  final Map<String, int> _selectedAnswers = {};

  IconData _iconForKey(String key) {
    switch (key) {
      case 'shield':
        return Icons.shield_outlined;
      case 'visibility':
        return Icons.visibility_outlined;
      case 'password':
        return Icons.password_rounded;
      case 'phishing':
        return Icons.phishing_rounded;
      case 'cloud':
        return Icons.cloud_off_outlined;
      case 'update':
        return Icons.system_update_outlined;
      case 'person_alert':
        return Icons.person_off_outlined;
      case 'wallet':
        return Icons.credit_card_off_outlined;
      case 'phone_alert':
        return Icons.phone_in_talk_outlined;
      case 'privacy':
        return Icons.privacy_tip_outlined;
      case 'key':
        return Icons.key_rounded;
      case 'two_fa':
        return Icons.phonelink_lock_rounded;
      case 'verify':
        return Icons.mark_email_read_outlined;
      case 'check_device':
        return Icons.system_security_update_good_rounded;
      case 'rights':
        return Icons.gavel_rounded;
      default:
        return Icons.info_outline_rounded;
    }
  }

  Color _accentForCategory(AwarenessCategory category, bool isLight) {
    switch (category) {
      case AwarenessCategory.overview:
        return isLight ? AppColors.navy : AppColors.lightBlue;
      case AwarenessCategory.causes:
        return AppColors.riskMedium;
      case AwarenessCategory.effects:
        return AppColors.riskHigh;
      case AwarenessCategory.prevention:
        return AppColors.riskSafe;
    }
  }

  int _correctCount(List<AwarenessQuizQuestion> questions) {
    var count = 0;
    for (final q in questions) {
      if (_selectedAnswers[q.id] == q.correctIndex) count++;
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final allItems = _service.allItems;
    final quizQuestions = _service.quizQuestions;

    final categoriesToShow = _selectedCategory == null
        ? AwarenessCategory.values
        : [_selectedCategory!];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Breach Awareness'),
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            // Hero Learning Banner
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
                      'LEARNING CENTER',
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
                    'Understand data breaches in plain English',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Learn what breaches are, why they happen, how they affect everyday people, and simple steps to stay safe — with real-life examples.',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(215),
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _HeroMetaChip(
                        icon: Icons.menu_book_rounded,
                        label: '${allItems.length} bite-size lessons',
                      ),
                      const _HeroMetaChip(
                        icon: Icons.lightbulb_outline_rounded,
                        label: 'Real-life examples',
                      ),
                      _HeroMetaChip(
                        icon: Icons.quiz_outlined,
                        label: '${quizQuestions.length}-question quiz',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Quick Link to Types of Data Breaches
            Card(
              color: isLight
                  ? AppColors.lightBlueSoft
                  : AppColors.darkSurfaceElevated,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.breachTypes),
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
                          Icons.category_outlined,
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
                              'Explore Types of Data Breaches',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              'Password leaks, financial exposure, identity theft & more',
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

            const SizedBox(height: 16),

            // Category Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  FilterChip(
                    label: const Text('All Topics'),
                    selected: _selectedCategory == null,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = null),
                  ),
                  const SizedBox(width: 8),
                  for (final category in AwarenessCategory.values) ...[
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

            const SizedBox(height: 20),

            // Educational Sections
            for (final category in categoriesToShow) ...[
              SectionHeader(
                title: _sectionHeading(category),
                subtitle: category.subtitle,
              ),
              const SizedBox(height: 10),
              for (var i = 0;
                  i < _service.itemsByCategory(category).length;
                  i++) ...[
                _AwarenessCard(
                  item: _service.itemsByCategory(category)[i],
                  icon: _iconForKey(
                    _service.itemsByCategory(category)[i].iconKey,
                  ),
                  accent: _accentForCategory(category, isLight),
                  initiallyExpanded:
                      category == AwarenessCategory.overview && i == 0,
                  isLight: isLight,
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
            ],

            // Interactive Quick Quiz
            SectionHeader(
              title: 'Quick Knowledge Check',
              subtitle: 'Test what you learned in 1 minute',
              actionLabel: _selectedAnswers.isEmpty ? null : 'Retake',
              onAction: _selectedAnswers.isEmpty
                  ? null
                  : () => setState(() => _selectedAnswers.clear()),
            ),
            const SizedBox(height: 10),
            if (_selectedAnswers.isNotEmpty) ...[
              _QuizScoreBanner(
                answered: _selectedAnswers.length,
                total: quizQuestions.length,
                correct: _correctCount(quizQuestions),
                isLight: isLight,
              ),
              const SizedBox(height: 12),
            ],
            for (var i = 0; i < quizQuestions.length; i++) ...[
              _QuizQuestionCard(
                index: i + 1,
                question: quizQuestions[i],
                selectedIndex: _selectedAnswers[quizQuestions[i].id],
                isLight: isLight,
                onSelect: (optionIndex) {
                  setState(() {
                    _selectedAnswers[quizQuestions[i].id] = optionIndex;
                  });
                },
              ),
              const SizedBox(height: 12),
            ],

            const SizedBox(height: 8),

            // Bottom Action Card
            Card(
              color: isLight
                  ? AppColors.lightBlueSoft
                  : AppColors.darkSurfaceElevated,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Put it into practice',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isLight ? AppColors.navy : AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Check your email exposure or complete your security hygiene checklist right now.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isLight
                            ? AppColors.navyMedium
                            : AppColors.lightBlueSoft,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: widget.onOpenCheck,
                            icon: const Icon(Icons.radar_rounded, size: 18),
                            label: const Text('Check Email'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: widget.onOpenGuide,
                            icon: const Icon(
                              Icons.checklist_rounded,
                              size: 18,
                            ),
                            label: const Text('Checklist'),
                          ),
                        ),
                      ],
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

  String _sectionHeading(AwarenessCategory category) {
    switch (category) {
      case AwarenessCategory.overview:
        return 'What Is a Data Breach?';
      case AwarenessCategory.causes:
        return 'Common Causes';
      case AwarenessCategory.effects:
        return 'Effects & Risks';
      case AwarenessCategory.prevention:
        return 'Prevention Methods';
    }
  }
}

class _HeroMetaChip extends StatelessWidget {
  const _HeroMetaChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white.withAlpha(22),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.lightBlue),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AwarenessCard extends StatelessWidget {
  const _AwarenessCard({
    required this.item,
    required this.icon,
    required this.accent,
    required this.initiallyExpanded,
    required this.isLight,
  });

  final AwarenessItem item;
  final IconData icon;
  final Color accent;
  final bool initiallyExpanded;
  final bool isLight;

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
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accent.withAlpha(26),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accent, size: 21),
          ),
          title: Text(
            item.title,
            style: theme.textTheme.titleSmall,
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              item.summary,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          children: [
            const Divider(height: 1),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.summary,
                style: theme.textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 18,
                    color:
                        isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Real-Life Example',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlueSoft,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.example,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  size: 16,
                  color: AppColors.riskSafe,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Takeaway: ${item.takeaway}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizScoreBanner extends StatelessWidget {
  const _QuizScoreBanner({
    required this.answered,
    required this.total,
    required this.correct,
    required this.isLight,
  });

  final int answered;
  final int total;
  final int correct;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    final complete = answered == total;
    final color = correct == total ? AppColors.riskSafe : AppColors.lightBlueDeep;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isLight ? color.withAlpha(24) : AppColors.darkSurfaceElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withAlpha(90)),
      ),
      child: Row(
        children: [
          Icon(
            complete ? Icons.emoji_events_outlined : Icons.quiz_outlined,
            color: isLight ? color : AppColors.lightBlue,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              complete
                  ? 'Quiz complete! You scored $correct of $total.'
                  : 'Progress: $answered of $total answered ($correct correct so far)',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: isLight ? AppColors.navy : AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizQuestionCard extends StatelessWidget {
  const _QuizQuestionCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
    required this.isLight,
    required this.onSelect,
  });

  final int index;
  final AwarenessQuizQuestion question;
  final int? selectedIndex;
  final bool isLight;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final answered = selectedIndex != null;
    final isCorrect = selectedIndex == question.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question $index',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
                color:
                    isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
              ),
            ),
            const SizedBox(height: 6),
            Text(question.question, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            for (var i = 0; i < question.options.length; i++) ...[
              _OptionRow(
                text: question.options[i],
                isSelected: selectedIndex == i,
                isCorrectOption: i == question.correctIndex,
                revealResult: answered,
                isLight: isLight,
                onTap: () => onSelect(i),
              ),
              if (i < question.options.length - 1) const SizedBox(height: 8),
            ],
            if (answered) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (isCorrect ? AppColors.riskSafe : AppColors.riskMedium)
                      .withAlpha(24),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isCorrect
                          ? Icons.check_circle_rounded
                          : Icons.info_outline_rounded,
                      size: 18,
                      color: isCorrect
                          ? AppColors.riskSafe
                          : AppColors.riskMedium,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        question.explanation,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.text,
    required this.isSelected,
    required this.isCorrectOption,
    required this.revealResult,
    required this.isLight,
    required this.onTap,
  });

  final String text;
  final bool isSelected;
  final bool isCorrectOption;
  final bool revealResult;
  final bool isLight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = isLight ? AppColors.borderLight : AppColors.darkBorder;
    Color bgColor = isLight ? AppColors.iceBackground : AppColors.darkBackground;
    IconData icon = Icons.circle_outlined;
    Color iconColor = Theme.of(context).colorScheme.onSurfaceVariant;

    if (revealResult) {
      if (isCorrectOption) {
        borderColor = AppColors.riskSafe;
        bgColor = AppColors.riskSafe.withAlpha(22);
        icon = Icons.check_circle_rounded;
        iconColor = AppColors.riskSafe;
      } else if (isSelected) {
        borderColor = AppColors.riskHigh;
        bgColor = AppColors.riskHigh.withAlpha(22);
        icon = Icons.cancel_rounded;
        iconColor = AppColors.riskHigh;
      }
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: isSelected ? 1.5 : 1),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: iconColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
