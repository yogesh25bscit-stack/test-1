enum RiskLevel {
  low,
  moderate,
  high,
  criticalAttention,
}

extension RiskLevelX on RiskLevel {
  String get label {
    switch (this) {
      case RiskLevel.low:
        return 'Low Risk';
      case RiskLevel.moderate:
        return 'Moderate Risk';
      case RiskLevel.high:
        return 'High Risk';
      case RiskLevel.criticalAttention:
        return 'Critical Attention';
    }
  }

  String get summary {
    switch (this) {
      case RiskLevel.low:
        return 'Your current habits show strong protection. Keep monitoring periodically.';
      case RiskLevel.moderate:
        return 'You have solid basics, with a few gaps that attackers could still exploit.';
      case RiskLevel.high:
        return 'Several important protections are missing. Take action soon to lower your risk.';
      case RiskLevel.criticalAttention:
        return 'Your accounts or personal data face serious exposure. Follow recovery steps right away.';
    }
  }
}

class RiskOption {
  const RiskOption({
    required this.label,
    required this.points,
    required this.reason,
  });

  final String label;

  /// Higher points mean higher risk (0 = safest, 3 = highest risk).
  final int points;
  final String reason;
}

class RiskQuestion {
  const RiskQuestion({
    required this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.recommendation,
  });

  final String id;
  final String category;
  final String question;
  final List<RiskOption> options;
  final String recommendation;
}

class RiskBreakdownItem {
  const RiskBreakdownItem({
    required this.question,
    required this.selectedOption,
    required this.recommendation,
  });

  final RiskQuestion question;
  final RiskOption selectedOption;
  final String recommendation;
}

class RiskEvaluation {
  const RiskEvaluation({
    required this.totalPoints,
    required this.maxPoints,
    required this.level,
    required this.breakdown,
    required this.recommendations,
  });

  final int totalPoints;
  final int maxPoints;
  final RiskLevel level;
  final List<RiskBreakdownItem> breakdown;
  final List<String> recommendations;

  int get riskPercent =>
      maxPoints == 0 ? 0 : ((totalPoints / maxPoints) * 100).round();
}
