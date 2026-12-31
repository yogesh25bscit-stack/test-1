import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class ScoreGaugeCard extends StatelessWidget {
  const ScoreGaugeCard({
    super.key,
    required this.score,
    required this.checklistCompleted,
    required this.checklistTotal,
    required this.exposedChecks,
    required this.onQuickCheck,
  });

  final int score;
  final int checklistCompleted;
  final int checklistTotal;
  final int exposedChecks;
  final VoidCallback onQuickCheck;

  Color _scoreColor() {
    if (score >= 80) return AppColors.riskSafe;
    if (score >= 55) return AppColors.riskMedium;
    return AppColors.riskHigh;
  }

  String _scoreLabel() {
    if (score >= 80) return 'Strong Posture';
    if (score >= 55) return 'Needs Attention';
    return 'At Risk';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = _scoreColor();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 82,
                  height: 82,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 82,
                        height: 82,
                        child: CircularProgressIndicator(
                          value: score / 100,
                          strokeWidth: 8,
                          backgroundColor: colorScheme.surfaceContainerHighest,
                          color: accent,
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Text(
                        '$score',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Security Readiness',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _scoreLabel(),
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: accent,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$checklistCompleted/$checklistTotal hygiene steps · '
                        '$exposedChecks exposed check${exposedChecks == 1 ? '' : 's'}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onQuickCheck,
                icon: const Icon(Icons.radar_rounded),
                label: const Text('Run Breach & Password Check'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
