class ScenarioChoice {
  const ScenarioChoice({
    required this.label,
    required this.isSafe,
    required this.explanation,
  });

  final String label;
  final bool isSafe;
  final String explanation;
}

class SecurityScenario {
  const SecurityScenario({
    required this.id,
    required this.category,
    required this.title,
    required this.situation,
    required this.choices,
    required this.lesson,
  });

  final String id;
  final String category;
  final String title;
  final String situation;
  final List<ScenarioChoice> choices;
  final String lesson;
}
