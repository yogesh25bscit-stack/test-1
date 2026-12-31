class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizResult {
  const QuizResult({
    required this.id,
    required this.score,
    required this.total,
    required this.completedAt,
    required this.modeLabel,
  });

  final String id;
  final int score;
  final int total;
  final DateTime completedAt;
  final String modeLabel;

  int get percentage => total == 0 ? 0 : ((score / total) * 100).round();

  String get grade {
    final pct = percentage;
    if (pct >= 90) return 'Excellent';
    if (pct >= 75) return 'Strong';
    if (pct >= 50) return 'Fair';
    return 'Needs Practice';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'score': score,
        'total': total,
        'completedAt': completedAt.toIso8601String(),
        'modeLabel': modeLabel,
      };

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      id: json['id'] as String,
      score: json['score'] as int,
      total: json['total'] as int,
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
      modeLabel: json['modeLabel'] as String? ?? 'Quiz',
    );
  }
}
