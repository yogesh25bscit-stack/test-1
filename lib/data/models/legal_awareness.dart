enum LegalSectionType {
  laws,
  rights,
  responsibilities,
  references,
}

extension LegalSectionTypeX on LegalSectionType {
  String get label {
    switch (this) {
      case LegalSectionType.laws:
        return 'Laws';
      case LegalSectionType.rights:
        return 'Privacy Rights';
      case LegalSectionType.responsibilities:
        return 'Responsibilities';
      case LegalSectionType.references:
        return 'Official Links';
    }
  }

  String get subtitle {
    switch (this) {
      case LegalSectionType.laws:
        return 'Core Indian laws that protect your digital data';
      case LegalSectionType.rights:
        return 'Your rights as a citizen (Data Principal)';
      case LegalSectionType.responsibilities:
        return 'Duties for both citizens and organizations';
      case LegalSectionType.references:
        return 'Verified Government of India portals & helplines';
    }
  }
}

class LegalTopic {
  const LegalTopic({
    required this.id,
    required this.section,
    required this.badge,
    required this.title,
    required this.summary,
    required this.keyPoints,
    required this.sourceLabel,
  });

  final String id;
  final LegalSectionType section;
  final String badge;
  final String title;
  final String summary;
  final List<String> keyPoints;
  final String sourceLabel;
}

class OfficialReference {
  const OfficialReference({
    required this.id,
    required this.name,
    required this.authority,
    required this.url,
    required this.purpose,
    this.helpline,
  });

  final String id;
  final String name;
  final String authority;
  final String url;
  final String purpose;
  final String? helpline;
}
