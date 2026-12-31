enum ActionPriority {
  urgent,
  high,
  routine,
}

extension ActionPriorityX on ActionPriority {
  String get label {
    switch (this) {
      case ActionPriority.urgent:
        return 'Urgent';
      case ActionPriority.high:
        return 'High';
      case ActionPriority.routine:
        return 'Routine';
    }
  }
}

class ActionPlanItem {
  const ActionPlanItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.riskPoints,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final ActionPriority priority;
  final int riskPoints;
}
