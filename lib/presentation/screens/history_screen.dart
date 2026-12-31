import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/responsive.dart';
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
  final _searchController = TextEditingController();
  _HistoryFilter _filter = _HistoryFilter.all;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
            child: const Text('Clear All'),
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
    final isLight = theme.brightness == Brightness.light;
    final padding = Responsive.pagePadding(context);
    final total = widget.controller.history.length;
    final exposed = widget.controller.exposedChecksCount;
    final clean = total - exposed;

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
        title: const Text('Check History'),
        actions: [
          if (total > 0)
            IconButton(
              tooltip: 'Clear history',
              onPressed: _confirmClearAll,
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: ResponsiveContainer(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                padding.left,
                padding.top,
                padding.right,
                10,
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search checked email or domain',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: padding.left),
                children: [
                  FilterChip(
                    label: Text('All ($total)'),
                    selected: _filter == _HistoryFilter.all,
                    onSelected: (_) =>
                        setState(() => _filter = _HistoryFilter.all),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text('Exposed ($exposed)'),
                    selected: _filter == _HistoryFilter.exposed,
                    onSelected: (_) =>
                        setState(() => _filter = _HistoryFilter.exposed),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text('Clean ($clean)'),
                    selected: _filter == _HistoryFilter.clean,
                    onSelected: (_) =>
                        setState(() => _filter = _HistoryFilter.clean),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 68,
                              height: 68,
                              decoration: BoxDecoration(
                                color: isLight
                                    ? AppColors.lightBlueSoft
                                    : AppColors.darkSurfaceElevated,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.history_toggle_off_rounded,
                                size: 32,
                                color: isLight
                                    ? AppColors.navy
                                    : AppColors.lightBlue,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'No matching checks',
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Run an email or domain lookup to keep track of your results here.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              onPressed: () => widget.controller.setTab(1),
                              icon: const Icon(Icons.radar_rounded, size: 18),
                              label: const Text('Run a Check'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        padding.left,
                        4,
                        padding.right,
                        padding.bottom,
                      ),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final highest = item.highestSeverity;
                        return Card(
                          child: ListTile(
                            contentPadding: const EdgeInsets.fromLTRB(
                              14,
                              8,
                              6,
                              8,
                            ),
                            leading: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: isLight
                                    ? AppColors.lightBlueSoft
                                    : AppColors.navySoft.withAlpha(150),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item.isEmail
                                    ? Icons.alternate_email_rounded
                                    : Icons.language_rounded,
                                color: isLight
                                    ? AppColors.navy
                                    : AppColors.lightBlue,
                              ),
                            ),
                            title: Text(
                              item.target,
                              style: theme.textTheme.titleSmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                '${DateFormatter.dateTime(item.checkedAt)} · '
                                '${item.matchedBreaches.length} match'
                                '${item.matchedBreaches.length == 1 ? '' : 'es'}',
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                highest != null
                                    ? RiskBadge.fromSeverity(highest)
                                    : RiskBadge.safe(),
                                IconButton(
                                  tooltip: 'Remove entry',
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    size: 18,
                                  ),
                                  onPressed: () => widget.controller
                                      .deleteHistoryItem(item.id),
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
      ),
    );
  }
}
