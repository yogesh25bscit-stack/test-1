import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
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
      return '${(count / 1000000).toStringAsFixed(2)}M affected';
    }
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(0)}K affected';
    }
    return '$count affected';
  }

  String _initial(String title) {
    final trimmed = title.trim();
    return trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isLight = theme.brightness == Brightness.light;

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
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isLight
                          ? AppColors.lightBlueSoft
                          : AppColors.navySoft.withAlpha(160),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isLight
                            ? AppColors.lightBlueBorder
                            : AppColors.lightBlue.withAlpha(80),
                      ),
                    ),
                    child: Text(
                      _initial(breach.title),
                      style: TextStyle(
                        color: isLight ? AppColors.navy : AppColors.lightBlue,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          breach.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${breach.domain} · ${DateFormatter.shortDate(breach.breachDate)}',
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  RiskBadge.fromSeverity(breach.severity),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                breach.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.groups_outlined,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    _formatAccounts(breach.exposedAccounts),
                    style: theme.textTheme.labelMedium,
                  ),
                  const Spacer(),
                  Text(
                    'View report',
                    style: TextStyle(
                      color: colorScheme.secondary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: colorScheme.secondary,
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
    final colorScheme = theme.colorScheme;
    final isLight = theme.brightness == Brightness.light;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                            style: theme.textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${breach.domain} · ${DateFormatter.shortDate(breach.breachDate)} · ${_formatAccounts(breach.exposedAccounts)}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    RiskBadge.fromSeverity(breach.severity),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'What happened',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 6),
                Text(breach.summary, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 18),
                Text(
                  'Exposed data types',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: breach.dataClasses
                      .map(
                        (item) => Chip(
                          avatar: Icon(
                            Icons.shield_outlined,
                            size: 16,
                            color: colorScheme.secondary,
                          ),
                          label: Text(item),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isLight
                        ? AppColors.lightBlueSoft
                        : AppColors.darkSurfaceElevated,
                    borderRadius: BorderRadius.circular(16),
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
                        Icons.verified_outlined,
                        color: isLight ? AppColors.navy : AppColors.lightBlue,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Recommended next step',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: isLight
                                    ? AppColors.navy
                                    : AppColors.lightBlueSoft,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              breach.recommendedAction,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
