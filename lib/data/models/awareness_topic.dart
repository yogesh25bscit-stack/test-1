enum AwarenessCategory {
  overview,
  causes,
  effects,
  prevention,
}

extension AwarenessCategoryX on AwarenessCategory {
  String get label {
    switch (this) {
      case AwarenessCategory.overview:
        return 'Overview';
      case AwarenessCategory.causes:
        return 'Causes';
      case AwarenessCategory.effects:
        return 'Effects';
      case AwarenessCategory.prevention:
        return 'Prevention';
    }
  }

  String get subtitle {
    switch (this) {
      case AwarenessCategory.overview:
        return 'Understand what a breach really means';
      case AwarenessCategory.causes:
        return 'How personal information gets exposed';
      case AwarenessCategory.effects:
        return 'What can happen after data leaks';
      case AwarenessCategory.prevention:
        return 'Simple habits to protect yourself';
    }
  }
}

class AwarenessItem {
  const AwarenessItem({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    required this.example,
    required this.takeaway,
    required this.iconKey,
  });

  final String id;
  final AwarenessCategory category;
  final String title;
  final String summary;
  final String example;
  final String takeaway;
  final String iconKey;
}

class AwarenessQuizQuestion {
  const AwarenessQuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
