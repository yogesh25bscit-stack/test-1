import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/legal_awareness.dart';
import '../../data/services/legal_awareness_service.dart';
import '../widgets/section_header.dart';

class LegalAwarenessScreen extends StatefulWidget {
  const LegalAwarenessScreen({super.key});

  @override
  State<LegalAwarenessScreen> createState() => _LegalAwarenessScreenState();
}

class _LegalAwarenessScreenState extends State<LegalAwarenessScreen> {
  final LegalAwarenessService _service = LegalAwarenessService();
  LegalSectionType? _selectedSection;

  Future<void> _copyText(String value, String label) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied to clipboard')),
    );
  }

  Color _accentForSection(LegalSectionType section, bool isLight) {
    switch (section) {
      case LegalSectionType.laws:
        return isLight ? AppColors.navy : AppColors.lightBlue;
      case LegalSectionType.rights:
        return AppColors.lightBlueDeep;
      case LegalSectionType.responsibilities:
        return AppColors.riskSafe;
      case LegalSectionType.references:
        return isLight ? AppColors.navySoft : AppColors.lightBlue;
    }
  }

  IconData _iconForSection(LegalSectionType section) {
    switch (section) {
      case LegalSectionType.laws:
        return Icons.balance_rounded;
      case LegalSectionType.rights:
        return Icons.verified_user_outlined;
      case LegalSectionType.responsibilities:
        return Icons.handshake_outlined;
      case LegalSectionType.references:
        return Icons.account_balance_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);

    final showLaws = _selectedSection == null ||
        _selectedSection == LegalSectionType.laws;
    final showRights = _selectedSection == null ||
        _selectedSection == LegalSectionType.rights;
    final showResp = _selectedSection == null ||
        _selectedSection == LegalSectionType.responsibilities;
    final showRefs = _selectedSection == null ||
        _selectedSection == LegalSectionType.references;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Awareness · India'),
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
                      'INDIAN DATA PROTECTION GUIDE',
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
                    'Know your data rights under Indian law',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A simple guide to the DPDP Act 2023, DPDP Rules 2025, IT Act 2000, your privacy rights, citizen duties, and verified Government of India portals.',
                    style: TextStyle(
                      color: AppColors.white.withAlpha(215),
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Emergency Cyber Fraud Helpline 1930 Card
            Card(
              color: isLight
                  ? AppColors.lightBlueSoft
                  : AppColors.darkSurfaceElevated,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isLight
                            ? AppColors.navy
                            : AppColors.lightBlue.withAlpha(42),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(
                        Icons.support_agent_rounded,
                        color: isLight ? AppColors.white : AppColors.lightBlue,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cyber Fraud Helpline: 1930',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: isLight
                                  ? AppColors.navy
                                  : AppColors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Report financial cyberfraud fast via cybercrime.gov.in (MHA)',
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

            // Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  FilterChip(
                    label: const Text('All'),
                    selected: _selectedSection == null,
                    onSelected: (_) => setState(() => _selectedSection = null),
                  ),
                  const SizedBox(width: 8),
                  for (final section in LegalSectionType.values) ...[
                    FilterChip(
                      label: Text(section.label),
                      selected: _selectedSection == section,
                      onSelected: (_) =>
                          setState(() => _selectedSection = section),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            if (showLaws) ...[
              SectionHeader(
                title: 'Indian Data Protection Laws',
                subtitle: LegalSectionType.laws.subtitle,
              ),
              const SizedBox(height: 10),
              for (final topic
                  in _service.topicsBySection(LegalSectionType.laws)) ...[
                _LegalTopicCard(
                  topic: topic,
                  icon: _iconForSection(topic.section),
                  accent: _accentForSection(topic.section, isLight),
                  isLight: isLight,
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 12),
            ],

            if (showRights) ...[
              SectionHeader(
                title: 'Your Privacy Rights',
                subtitle: LegalSectionType.rights.subtitle,
              ),
              const SizedBox(height: 10),
              for (final topic
                  in _service.topicsBySection(LegalSectionType.rights)) ...[
                _LegalTopicCard(
                  topic: topic,
                  icon: _iconForSection(topic.section),
                  accent: _accentForSection(topic.section, isLight),
                  isLight: isLight,
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 12),
            ],

            if (showResp) ...[
              SectionHeader(
                title: 'Responsibilities & Duties',
                subtitle: LegalSectionType.responsibilities.subtitle,
              ),
              const SizedBox(height: 10),
              for (final topic in _service
                  .topicsBySection(LegalSectionType.responsibilities)) ...[
                _LegalTopicCard(
                  topic: topic,
                  icon: _iconForSection(topic.section),
                  accent: _accentForSection(topic.section, isLight),
                  isLight: isLight,
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 12),
            ],

            if (showRefs) ...[
              SectionHeader(
                title: 'Official Government References',
                subtitle: LegalSectionType.references.subtitle,
              ),
              const SizedBox(height: 10),
              for (final ref in _service.officialReferences) ...[
                _ReferenceCard(
                  reference: ref,
                  isLight: isLight,
                  onCopyUrl: () => _copyText(ref.url, ref.name),
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 8),
            ],

            // Educational Disclaimer
            Card(
              color: isLight
                  ? AppColors.iceSurface
                  : AppColors.darkSurfaceElevated,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        LegalAwarenessService.disclaimer,
                        style: theme.textTheme.bodySmall,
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

class _LegalTopicCard extends StatelessWidget {
  const _LegalTopicCard({
    required this.topic,
    required this.icon,
    required this.accent,
    required this.isLight,
  });

  final LegalTopic topic;
  final IconData icon;
  final Color accent;
  final bool isLight;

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accent.withAlpha(26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: accent, size: 21),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isLight
                              ? AppColors.lightBlueSoft
                              : AppColors.darkSurfaceElevated,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          topic.badge,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                            color: isLight
                                ? AppColors.lightBlueDeep
                                : AppColors.lightBlue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(topic.title, style: theme.textTheme.titleSmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(topic.summary, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 10),
            for (final point in topic.keyPoints)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 16,
                      color: isLight
                          ? AppColors.lightBlueDeep
                          : AppColors.lightBlue,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        point,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 6),
            const Divider(height: 1),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.source_outlined,
                  size: 14,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    'Ref: ${topic.sourceLabel}',
                    style: theme.textTheme.labelSmall,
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

class _ReferenceCard extends StatelessWidget {
  const _ReferenceCard({
    required this.reference,
    required this.isLight,
    required this.onCopyUrl,
  });

  final OfficialReference reference;
  final bool isLight;
  final VoidCallback onCopyUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: isLight
                        ? AppColors.lightBlueSoft
                        : AppColors.navySoft.withAlpha(150),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    Icons.account_balance_outlined,
                    size: 20,
                    color: isLight ? AppColors.navy : AppColors.lightBlue,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(reference.name, style: theme.textTheme.titleSmall),
                      Text(
                        reference.authority,
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                if (reference.helpline != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.riskSafe.withAlpha(24),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Dial ${reference.helpline}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.riskSafe,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(reference.purpose, style: theme.textTheme.bodySmall),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: isLight
                    ? AppColors.iceBackground
                    : AppColors.darkBackground,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isLight ? AppColors.borderLight : AppColors.darkBorder,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      reference.url,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isLight
                            ? AppColors.lightBlueDeep
                            : AppColors.lightBlue,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: onCopyUrl,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.copy_rounded,
                            size: 15,
                            color: isLight
                                ? AppColors.navy
                                : AppColors.lightBlue,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Copy',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isLight
                                  ? AppColors.navy
                                  : AppColors.lightBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
