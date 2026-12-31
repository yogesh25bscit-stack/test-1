enum LearningCategory {
  passwords,
  phishing,
  banking,
  socialMedia,
  mobile,
}

extension LearningCategoryX on LearningCategory {
  String get label {
    switch (this) {
      case LearningCategory.passwords:
        return 'Passwords';
      case LearningCategory.phishing:
        return 'Phishing';
      case LearningCategory.banking:
        return 'Online Banking';
      case LearningCategory.socialMedia:
        return 'Social Media';
      case LearningCategory.mobile:
        return 'Mobile Security';
    }
  }
}

class LearningModule {
  const LearningModule({
    required this.id,
    required this.category,
    required this.title,
    required this.readMinutes,
    required this.summary,
    required this.doList,
    required this.dontList,
  });

  final String id;
  final LearningCategory category;
  final String title;
  final int readMinutes;
  final String summary;
  final List<String> doList;
  final List<String> dontList;
}
