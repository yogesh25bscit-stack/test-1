import 'package:flutter/material.dart';

import '../../core/utils/date_formatter.dart';
import '../controllers/breachly_controller.dart';
import '../widgets/risk_badge.dart';

enum _HistoryFilter { all, exposed, clean }

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  _HistoryFilter _filter = _HistoryFilter.all;
  String _query = '';

  Future<void> _confirmClearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear check history?'),
        content: const Text(
          'This removes all saved lookup entries from your current session.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      widget.controller.clearHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final items = widget.controller.history.where((item) {
      final matchesFilter = switch (_filter) {
        _HistoryFilter.all => true,
        _HistoryFilter.exposed => item.isExposed,
        _HistoryFilter.clean => !item.isExposed,
      };
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty || item.target.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Check History',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (widget.controller.history.isNotEmpty)
            IconButton(
              tooltip: 'Clear history',
              onPressed: _confirmClearAll,
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                hintText: 'Filter by email or domain',
                prefixIcon: Icon(Icons.filter_list_rounded),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _filter == _HistoryFilter.all,
                  onSelected: (_) =>
                      setState(() => _filter = _HistoryFilter.all),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Exposed'),
                  selected: _filter == _HistoryFilter.exposed,
                  onSelected: (_) =>
                      setState(() => _filter = _HistoryFilter.exposed),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Clean'),
                  selected: _filter == _HistoryFilter.clean,
                  onSelected: (_) =>
                      setState(() => _filter = _HistoryFilter.clean),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.history_toggle_off_rounded,
                            size: 48,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching checks yet',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Run an email or domain check to record it here.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final highest = item.highestSeverity;
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          leading: Icon(
                            item.isEmail
                                ? Icons.alternate_email_rounded
                                : Icons.language_rounded,
                            color: colorScheme.primary,
                          ),
                          title: Text(
                            item.target,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${DateFormatter.dateTime(item.checkedAt)} · '
                            '${item.matchedBreaches.length} match'
                            '${item.matchedBreaches.length == 1 ? '' : 'es'}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              highest != null
                                  ? RiskBadge.fromSeverity(highest)
                                  : RiskBadge.safe(),
                              IconButton(
                                tooltip: 'Remove entry',
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () =>
                                    widget.controller.deleteHistoryItem(item.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
