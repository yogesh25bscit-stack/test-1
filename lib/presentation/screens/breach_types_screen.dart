import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/breach_record.dart';
import '../../data/models/breach_type.dart';
import '../../data/services/breach_types_service.dart';
import '../widgets/risk_badge.dart';
import '../widgets/section_header.dart';

class BreachTypesScreen extends StatefulWidget {
  const BreachTypesScreen({
    super.key,
    required this.onOpenCheck,
  });

  final VoidCallback onOpenCheck;

  @override
  State<BreachTypesScreen> createState() => _BreachTypesScreenState();
}

class _BreachTypesScreenState extends State<BreachTypesScreen> {
  final BreachTypesService _service = BreachTypesService();
  BreachSeverity? _selectedSeverity;

  IconData _iconForKey(String key) {
    switch (key) {
      case 'password':
        return Icons.password_rounded;
      case 'financial':
        return Icons.credit_card_off_outlined;
      case 'identity':
        return Icons.badge_outlined;
      case 'unauthorized':
        return Icons.no_encryption_gmailerrorred_outlined;
      case 'ransomware':
        return Icons.lock_person_outlined;
      case 'accidental':
        return Icons.cloud_off_outlined;
      default:
        return Icons.security_outlined;
    }
  }

  Color _accentForSeverity(BreachSeverity severity) {
    switch (severity) {
      case BreachSeverity.low:
        return AppColors.riskLow;
      case BreachSeverity.medium:
        return AppColors.riskMedium;
      case BreachSeverity.high:
        return AppColors.riskHigh;
      case BreachSeverity.critical:
        return AppColors.riskCritical;
    }
  }

  void _showTypeDetails(BuildContext context, BreachTypeInfo info) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final accent = _accentForSeverity(info.severity);

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.78,
          minChildSize: 0.45,
          maxChildSize: 0.94,
          expand: false,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: accent.withAlpha(28),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _iconForKey(info.iconKey),
                        color: accent,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            info.title,
                            style: theme.textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 6),
                          RiskBadge.fromSeverity(info.severity),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text('What it is', style: theme.textTheme.titleSmall),
                const SizedBox(height: 6),
                Text(info.whatItIs, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 18),
                Text('Data commonly exposed', style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: info.exposedData
                      .map(
                        (item) => Chip(
                          avatar: Icon(
                            Icons.shield_outlined,
                            size: 16,
                            color: isLight
                                ? AppColors.lightBlueDeep
                                : AppColors.lightBlue,
                          ),
                          label: Text(item),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 18),
                Text('How it happens', style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                _BulletList(
                  items: info.howItHappens,
                  icon: Icons.arrow_right_rounded,
                  iconColor:
                      isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
                ),
                const SizedBox(height: 16),
                Container(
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
                        Icons.lightbulb_outline_rounded,
                        size: 20,
                        color: isLight
                            ? AppColors.lightBlueDeep
                            : AppColors.lightBlue,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Real-World Example',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: isLight
                                    ? AppColors.navy
                                    : AppColors.lightBlueSoft,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              info.example,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text('Warning signs', style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                _BulletList(
                  items: info.warningSigns,
                  icon: Icons.visibility_outlined,
                  iconColor: AppColors.riskMedium,
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.riskSafe.withAlpha(22),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.riskSafe.withAlpha(90),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.verified_user_outlined,
                            size: 18,
                            color: AppColors.riskSafe,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'What to do right away',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: AppColors.riskSafe,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _BulletList(
                        items: info.whatToDo,
                        icon: Icons.check_circle_rounded,
                        iconColor: AppColors.riskSafe,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    widget.onOpenCheck();
                  },
                  icon: const Icon(Icons.radar_rounded),
                  label: const Text('Check My Email Exposure'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);
    final types = _selectedSeverity == null
        ? _service.allTypes
        : _service.bySeverity(_selectedSeverity!);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Types of Data Breaches'),
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            // Hero Header Banner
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
                      'THREAT CATALOG',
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
                    'Know the different kinds of breaches',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Explore password leaks, financial data exposure, identity theft, unauthorized access, and more — tap any card for examples and recovery steps.',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(215),
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Severity Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  FilterChip(
                    label: Text('All (${_service.allTypes.length})'),
                    selected: _selectedSeverity == null,
                    onSelected: (_) =>
                        setState(() => _selectedSeverity = null),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Critical'),
                    selected: _selectedSeverity == BreachSeverity.critical,
                    onSelected: (_) => setState(
                      () => _selectedSeverity = BreachSeverity.critical,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('High'),
                    selected: _selectedSeverity == BreachSeverity.high,
                    onSelected: (_) => setState(
                      () => _selectedSeverity = BreachSeverity.high,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Medium'),
                    selected: _selectedSeverity == BreachSeverity.medium,
                    onSelected: (_) => setState(
                      () => _selectedSeverity = BreachSeverity.medium,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SectionHeader(
              title: _selectedSeverity == null
                  ? 'All Breach Categories'
                  : '${_selectedSeverity!.label} Risk Breaches',
              subtitle: 'Tap a card for full details, signs & action steps',
            ),
            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, constraints) {
                final useTwoColumns = constraints.maxWidth >= 680;
                if (!useTwoColumns) {
                  return Column(
                    children: [
                      for (final info in types) ...[
                        _BreachTypeCard(
                          info: info,
                          icon: _iconForKey(info.iconKey),
                          accent: _accentForSeverity(info.severity),
                          onTap: () => _showTypeDetails(context, info),
                        ),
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
                    for (final info in types)
                      SizedBox(
                        width: cardWidth,
                        child: _BreachTypeCard(
                          info: info,
                          icon: _iconForKey(info.iconKey),
                          accent: _accentForSeverity(info.severity),
                          onTap: () => _showTypeDetails(context, info),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _BreachTypeCard extends StatelessWidget {
  const _BreachTypeCard({
    required this.info,
    required this.icon,
    required this.accent,
    required this.onTap,
  });

  final BreachTypeInfo info;
  final IconData icon;
  final Color accent;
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
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.withAlpha(26),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(icon, color: accent, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          info.title,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        RiskBadge.fromSeverity(info.severity),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                info.whatItIs,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: info.exposedData
                    .take(3)
                    .map(
                      (item) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isLight
                              ? AppColors.iceSurface
                              : AppColors.darkSurfaceElevated,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlueSoft,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'View example & recovery steps',
                    style: TextStyle(
                      color: theme.colorScheme.secondary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: theme.colorScheme.secondary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({
    required this.items,
    required this.icon,
    required this.iconColor,
  });

  final List<String> items;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 18, color: iconColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
