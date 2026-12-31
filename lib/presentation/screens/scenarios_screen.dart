import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/security_scenario.dart';
import '../../data/services/scenarios_service.dart';
import '../widgets/section_header.dart';

class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});

  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  final ScenariosService _service = ScenariosService();
  final Map<String, int> _selectedChoices = {};

  int _safeChoiceCount(List<SecurityScenario> scenarios) {
    var count = 0;
    for (final scenario in scenarios) {
      final idx = _selectedChoices[scenario.id];
      if (idx != null && scenario.choices[idx].isSafe) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final scenarios = _service.allScenarios;
    final answered = _selectedChoices.length;
    final safeCount = _safeChoiceCount(scenarios);
    final progress = scenarios.isEmpty ? 0.0 : answered / scenarios.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-World Scenarios'),
        actions: [
          if (_selectedChoices.isNotEmpty)
            IconButton(
              tooltip: 'Reset scenarios',
              onPressed: () => setState(() => _selectedChoices.clear()),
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
                          'INTERACTIVE PRACTICE',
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
                        '$safeCount/${scenarios.length} safe',
                        style: const TextStyle(
                          color: AppColors.lightBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'What would you do?',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Choose an action in each everyday situation to see right away whether it is safe or unsafe—and why.',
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

            const SizedBox(height: 18),

            const SectionHeader(
              title: 'Practice Scenarios',
              subtitle: 'Tap an option to get instant safety feedback',
            ),
            const SizedBox(height: 10),

            for (var i = 0; i < scenarios.length; i++) ...[
              _ScenarioCard(
                index: i + 1,
                scenario: scenarios[i],
                selectedIndex: _selectedChoices[scenarios[i].id],
                isLight: isLight,
                onSelect: (choiceIndex) {
                  setState(() {
                    _selectedChoices[scenarios[i].id] = choiceIndex;
                  });
                },
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.index,
    required this.scenario,
    required this.selectedIndex,
    required this.isLight,
    required this.onSelect,
  });

  final int index;
  final SecurityScenario scenario;
  final int? selectedIndex;
  final bool isLight;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedChoice =
        selectedIndex == null ? null : scenario.choices[selectedIndex!];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'SCENARIO $index',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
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
                    scenario.category,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(scenario.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isLight
                    ? AppColors.lightBlueSoft
                    : AppColors.darkSurfaceElevated,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isLight
                      ? AppColors.lightBlueBorder
                      : AppColors.darkBorder,
                ),
              ),
              child: Text(
                scenario.situation,
                style: theme.textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < scenario.choices.length; i++) ...[
              _ChoiceTile(
                choice: scenario.choices[i],
                isSelected: selectedIndex == i,
                revealResult: selectedIndex != null,
                isLight: isLight,
                onTap: () => onSelect(i),
              ),
              if (i < scenario.choices.length - 1) const SizedBox(height: 8),
            ],
            if (selectedChoice != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (selectedChoice.isSafe
                          ? AppColors.riskSafe
                          : AppColors.riskHigh)
                      .withAlpha(22),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: (selectedChoice.isSafe
                            ? AppColors.riskSafe
                            : AppColors.riskHigh)
                        .withAlpha(90),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          selectedChoice.isSafe
                              ? Icons.verified_user_outlined
                              : Icons.warning_amber_rounded,
                          size: 18,
                          color: selectedChoice.isSafe
                              ? AppColors.riskSafe
                              : AppColors.riskHigh,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          selectedChoice.isSafe
                              ? 'Safe Action'
                              : 'Unsafe Action',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: selectedChoice.isSafe
                                ? AppColors.riskSafe
                                : AppColors.riskHigh,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      selectedChoice.explanation,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Key Lesson: ${scenario.lesson}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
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

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.choice,
    required this.isSelected,
    required this.revealResult,
    required this.isLight,
    required this.onTap,
  });

  final ScenarioChoice choice;
  final bool isSelected;
  final bool revealResult;
  final bool isLight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = isLight ? AppColors.borderLight : AppColors.darkBorder;
    Color bgColor = isLight ? AppColors.iceBackground : AppColors.darkBackground;
    IconData icon = Icons.radio_button_off_rounded;
    Color iconColor = Theme.of(context).colorScheme.onSurfaceVariant;

    if (revealResult) {
      if (choice.isSafe) {
        borderColor = AppColors.riskSafe;
        bgColor = AppColors.riskSafe.withAlpha(20);
        icon = Icons.check_circle_rounded;
        iconColor = AppColors.riskSafe;
      } else if (isSelected) {
        borderColor = AppColors.riskHigh;
        bgColor = AppColors.riskHigh.withAlpha(20);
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
          border: Border.all(color: borderColor, width: isSelected ? 1.6 : 1),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: iconColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                choice.label,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
