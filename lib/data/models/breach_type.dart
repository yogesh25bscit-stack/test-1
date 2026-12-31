import 'breach_record.dart';

class BreachTypeInfo {
  const BreachTypeInfo({
    required this.id,
    required this.title,
    required this.shortLabel,
    required this.severity,
    required this.iconKey,
    required this.whatItIs,
    required this.howItHappens,
    required this.example,
    required this.exposedData,
    required this.warningSigns,
    required this.whatToDo,
  });

  final String id;
  final String title;
  final String shortLabel;
  final BreachSeverity severity;
  final String iconKey;
  final String whatItIs;
  final List<String> howItHappens;
  final String example;
  final List<String> exposedData;
  final List<String> warningSigns;
  final List<String> whatToDo;
}
