import 'package:flutter/material.dart';

import '../../core/utils/date_formatter.dart';
import '../../data/models/breach_record.dart';
import 'risk_badge.dart';

class BreachCard extends StatelessWidget {
  const BreachCard({
    super.key,
    required this.breach,
    this.onTap,
  });

  final BreachRecord breach;
  final VoidCallback? onTap;

  String _formatAccounts(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(2)}M accounts';
    }
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(0)}K accounts';
    }
    return '$count accounts';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap ?? () => _showDetailsSheet(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          breach.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${breach.domain} · ${DateFormatter.shortDate(breach.breachDate)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  RiskBadge.fromSeverity(breach.severity),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                breach.summary,
                style: theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatAccounts(breach.exposedAccounts),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'View details',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetailsSheet(BuildContext context) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      breach.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  RiskBadge.fromSeverity(breach.severity),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${breach.domain} · ${DateFormatter.shortDate(breach.breachDate)} · ${_formatAccounts(breach.exposedAccounts)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Text(breach.summary, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 16),
              Text(
                'Exposed data classes',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: breach.dataClasses
                    .map((item) => Chip(label: Text(item)))
                    .toList(),
              ),
              const SizedBox(height: 16),
              Text(
                'Recommended action',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(breach.recommendedAction, style: theme.textTheme.bodyMedium),
            ],
          ),
        );
      },
    );
  }
}
