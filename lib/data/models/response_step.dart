enum ResponseUrgency {
  immediate,
  within24Hours,
  followUp,
}

extension ResponseUrgencyX on ResponseUrgency {
  String get label {
    switch (this) {
      case ResponseUrgency.immediate:
        return 'First Hour';
      case ResponseUrgency.within24Hours:
        return 'Within 24 Hours';
      case ResponseUrgency.followUp:
        return 'Long-Term';
    }
  }

  String get subtitle {
    switch (this) {
      case ResponseUrgency.immediate:
        return 'Stop ongoing damage right away';
      case ResponseUrgency.within24Hours:
        return 'Secure accounts, cards, and report fraud';
      case ResponseUrgency.followUp:
        return 'Monitor activity and prevent repeat incidents';
    }
  }
}

class ResponseStep {
  const ResponseStep({
    required this.id,
    required this.stepNumber,
    required this.urgency,
    required this.title,
    required this.summary,
    required this.actions,
    required this.tip,
  });

  final String id;
  final int stepNumber;
  final ResponseUrgency urgency;
  final String title;
  final String summary;
  final List<String> actions;
  final String tip;
}
