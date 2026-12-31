import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../controllers/checklist_controller.dart';

enum _TaskFilter { all, pending, completed }

class ResponseChecklistScreen extends StatefulWidget {
  const ResponseChecklistScreen({
    super.key,
    required this.controller,
  });

  final ChecklistController controller;

  @override
  State<ResponseChecklistScreen> createState() =>
      _ResponseChecklistScreenState();
}

class _ResponseChecklistScreenState extends State<ResponseChecklistScreen> {
  _TaskFilter _filter = _TaskFilter.all;

  @override
  void initState() {
    super.initState();
    if (!widget.controller.isLoaded) {
      widget.controller.load();
    }
  }

  Future<void> _showAddTaskDialog() async {
    final textController = TextEditingController();
    String selectedCategory = 'Custom';
    const categories = [
      'Custom',
      'Passwords',
      'Security',
      'Financial',
      'Privacy',
      'Reporting',
    ];

    final added = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add custom task'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: textController,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Task description',
                      hintText: 'e.g. Call bank to freeze debit card',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Category',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final cat in categories)
                        ChoiceChip(
                          label: Text(cat),
                          selected: selectedCategory == cat,
                          onSelected: (_) =>
                              setDialogState(() => selectedCategory = cat),
                        ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (textController.text.trim().isEmpty) return;
                    Navigator.of(dialogContext).pop(true);
                  },
                  child: const Text('Add Task'),
                ),
              ],
            );
          },
        );
      },
    );

    if (added == true) {
      await widget.controller.addCustomTask(
        textController.text,
        category: selectedCategory,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task added and saved locally.')),
      );
    }
    textController.dispose();
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset checklist?'),
        content: const Text(
          'This restores the default response tasks and clears saved progress.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await widget.controller.resetToDefaults();
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final visibleTasks = controller.tasks.where((task) {
          switch (_filter) {
            case _TaskFilter.all:
              return true;
            case _TaskFilter.pending:
              return !task.isCompleted;
            case _TaskFilter.completed:
              return task.isCompleted;
          }
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Response Checklist'),
            actions: [
              IconButton(
                tooltip: 'Reset checklist',
                onPressed: _confirmReset,
                icon: const Icon(Icons.restart_alt_rounded),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _showAddTaskDialog,
            backgroundColor: isLight ? AppColors.navy : AppColors.lightBlue,
            foregroundColor: isLight ? AppColors.white : AppColors.navyDeep,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add Task'),
          ),
          body: ResponsiveContainer(
            child: ListView(
              padding: padding.copyWith(bottom: 92),
              children: [
                // Navy Progress Card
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
                              'SAVED LOCALLY',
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
                            '${controller.progressPercent}%',
                            style: const TextStyle(
                              color: AppColors.lightBlue,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${controller.completedCount} of ${controller.totalCount} tasks completed',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        controller.pendingCount == 0 &&
                                controller.totalCount > 0
                            ? 'Great job — every response task is done!'
                            : '${controller.pendingCount} remaining · ${controller.customCount} custom',
                        style: TextStyle(
                          color: AppColors.white.withAlpha(210),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: controller.progress,
                          minHeight: 10,
                          color: AppColors.lightBlue,
                          backgroundColor: AppColors.white.withAlpha(42),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Filter Chips
                SizedBox(
                  height: 42,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    children: [
                      FilterChip(
                        label: Text('All (${controller.totalCount})'),
                        selected: _filter == _TaskFilter.all,
                        onSelected: (_) =>
                            setState(() => _filter = _TaskFilter.all),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text('Pending (${controller.pendingCount})'),
                        selected: _filter == _TaskFilter.pending,
                        onSelected: (_) =>
                            setState(() => _filter = _TaskFilter.pending),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text('Completed (${controller.completedCount})'),
                        selected: _filter == _TaskFilter.completed,
                        onSelected: (_) =>
                            setState(() => _filter = _TaskFilter.completed),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                if (visibleTasks.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.task_alt_rounded,
                            size: 40,
                            color: isLight
                                ? AppColors.lightBlueDeep
                                : AppColors.lightBlue,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _filter == _TaskFilter.completed
                                ? 'No completed tasks yet'
                                : 'No tasks in this view',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap a checkbox to track progress or add a custom task.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final task in visibleTasks) ...[
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: CheckboxListTile(
                        value: task.isCompleted,
                        onChanged: (_) => controller.toggleTask(task.id),
                        activeColor:
                            isLight ? AppColors.navy : AppColors.lightBlue,
                        checkColor:
                            isLight ? AppColors.white : AppColors.navyDeep,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          task.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color: task.isCompleted
                                ? theme.colorScheme.onSurfaceVariant
                                : null,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: isLight
                                      ? AppColors.lightBlueSoft
                                      : AppColors.darkSurfaceElevated,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  task.category,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: isLight
                                        ? AppColors.navy
                                        : AppColors.lightBlue,
                                  ),
                                ),
                              ),
                              if (task.isCustom) ...[
                                const SizedBox(width: 6),
                                Text(
                                  'Custom',
                                  style: theme.textTheme.labelSmall,
                                ),
                              ],
                            ],
                          ),
                        ),
                        secondary: task.isCustom
                            ? IconButton(
                                tooltip: 'Delete task',
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  size: 20,
                                ),
                                onPressed: () => controller.deleteTask(task.id),
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        );
      },
    );
  }
}
