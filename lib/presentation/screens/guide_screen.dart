import 'package:flutter/material.dart';

import '../controllers/breachly_controller.dart';
import '../widgets/section_header.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final checklistTips =
        controller.tips.where((t) => t.isChecklistItem).toList();
    final advisoryTips =
        controller.tips.where((t) => !t.isChecklistItem).toList();
    final progress = controller.checklistTotal == 0
        ? 0.0
        : controller.checklistCompleted / controller.checklistTotal;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Defense Guide',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Hygiene Progress',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        '${controller.checklistCompleted} of ${controller.checklistTotal}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: colorScheme.surfaceContainerHighest,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Action Checklist'),
          const SizedBox(height: 8),
          for (final tip in checklistTips) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: CheckboxListTile(
                value: controller.completedChecklistIds.contains(tip.id),
                onChanged: (_) => controller.toggleChecklistItem(tip.id),
                title: Text(
                  tip.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(tip.description),
                ),
                secondary: Chip(
                  label: Text(tip.category),
                  visualDensity: VisualDensity.compact,
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (advisoryTips.isNotEmpty) ...[
            const SizedBox(height: 12),
            const SectionHeader(title: 'Phishing & Alert Tips'),
            const SizedBox(height: 8),
            for (final tip in advisoryTips) ...[
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.tips_and_updates_outlined,
                    color: colorScheme.primary,
                  ),
                  title: Text(
                    tip.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(tip.description),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ),
    );
  }
}
