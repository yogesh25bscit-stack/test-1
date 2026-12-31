import 'breach_record.dart';

class CheckHistoryItem {
  const CheckHistoryItem({
    required this.id,
    required this.target,
    required this.checkedAt,
    required this.matchedBreaches,
    required this.isEmail,
  });

  final String id;
  final String target;
  final DateTime checkedAt;
  final List<BreachRecord> matchedBreaches;
  final bool isEmail;

  bool get isExposed => matchedBreaches.isNotEmpty;

  BreachSeverity? get highestSeverity {
    if (matchedBreaches.isEmpty) return null;
    BreachSeverity highest = matchedBreaches.first.severity;
    for (final breach in matchedBreaches.skip(1)) {
      if (breach.severity.index > highest.index) {
        highest = breach.severity;
      }
    }
    return highest;
  }
}
