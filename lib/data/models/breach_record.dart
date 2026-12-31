enum BreachSeverity {
  low,
  medium,
  high,
  critical,
}

extension BreachSeverityX on BreachSeverity {
  String get label {
    switch (this) {
      case BreachSeverity.low:
        return 'Low';
      case BreachSeverity.medium:
        return 'Medium';
      case BreachSeverity.high:
        return 'High';
      case BreachSeverity.critical:
        return 'Critical';
    }
  }
}

class BreachRecord {
  const BreachRecord({
    required this.id,
    required this.title,
    required this.domain,
    required this.breachDate,
    required this.severity,
    required this.exposedAccounts,
    required this.dataClasses,
    required this.summary,
    required this.recommendedAction,
  });

  final String id;
  final String title;
  final String domain;
  final DateTime breachDate;
  final BreachSeverity severity;
  final int exposedAccounts;
  final List<String> dataClasses;
  final String summary;
  final String recommendedAction;
}
