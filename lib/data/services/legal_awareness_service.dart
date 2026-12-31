import '../models/legal_awareness.dart';

/// Plain-language educational summary of Indian data protection laws,
/// privacy rights, responsibilities, and official government references.
class LegalAwarenessService {
  static const String disclaimer =
      'Educational summary only — not formal legal advice. Verify current provisions and notifications on official Government of India portals.';

  static const List<LegalTopic> _topics = [
    // Indian Data Protection Laws
    LegalTopic(
      id: 'law-dpdp',
      section: LegalSectionType.laws,
      badge: 'DPDP ACT 2023',
      title: 'Digital Personal Data Protection Act, 2023 & Rules, 2025',
      summary:
          'India\'s dedicated law for protecting digital personal data. It tells companies how they must ask for consent, keep your data safe, and handle complaints.',
      keyPoints: [
        'Applies when personal data is collected digitally inside India (or outside India to serve people in India).',
        'Companies must give a clear, simple notice explaining what data they need and why.',
        'Creates the Data Protection Board of India (DPBI) to handle complaints and impose penalties.',
        'DPDP Rules, 2025 provide implementation guidelines notified by MeitY.',
      ],
      sourceLabel: 'MeitY — Data Protection Framework',
    ),
    LegalTopic(
      id: 'law-it-act',
      section: LegalSectionType.laws,
      badge: 'IT ACT 2000',
      title: 'Information Technology Act, 2000 (amended 2008)',
      summary:
          'India\'s foundational law covering cybercrime, electronic records, digital signatures, and online fraud.',
      keyPoints: [
        'Section 43A: Civil liability for failing to use reasonable security practices for sensitive data.',
        'Section 66C: Punishes identity theft (fraudulent use of someone\'s password or ID).',
        'Section 66D: Punishes cheating by personation using phones or computers (phishing/impersonation).',
        'Section 66E: Protects personal privacy against capturing or sharing private images without consent.',
        'Section 70B: Establishes CERT-In as India\'s national cybersecurity agency.',
      ],
      sourceLabel: 'IT Act, 2000 / MeitY & India Code',
    ),
    LegalTopic(
      id: 'law-article-21',
      section: LegalSectionType.laws,
      badge: 'ARTICLE 21',
      title: 'Fundamental Right to Privacy',
      summary:
          'In 2017, the Supreme Court of India (K.S. Puttaswamy v. Union of India) affirmed that privacy is a fundamental right under Article 21 of the Constitution.',
      keyPoints: [
        'Protects personal autonomy, bodily privacy, and informational privacy.',
        'Any restriction on privacy must be backed by law, serve a legitimate aim, and be proportionate.',
        'Forms the constitutional foundation behind India\'s modern data protection framework.',
      ],
      sourceLabel: 'Constitution of India — Article 21',
    ),
    LegalTopic(
      id: 'law-cert-in',
      section: LegalSectionType.laws,
      badge: 'SEC. 70B',
      title: 'CERT-In Incident Reporting Directions',
      summary:
          'Under Section 70B of the IT Act, organizations and service providers must quickly report major cybersecurity incidents to CERT-In.',
      keyPoints: [
        'Data breaches, ransomware, and unauthorized access must be reported within 6 hours of noticing.',
        'Helps India\'s national agency warn affected users and limit wider cyber damage.',
        'Entities must maintain synced system logs to support investigations.',
      ],
      sourceLabel: 'CERT-In (cert-in.org.in)',
    ),

    // Privacy Rights (DPDP Act Chapter III + Consent)
    LegalTopic(
      id: 'right-access',
      section: LegalSectionType.rights,
      badge: 'SEC. 11',
      title: 'Right to Access Your Information',
      summary:
          'You can ask a company (Data Fiduciary) what personal data they hold about you and who they have shared it with.',
      keyPoints: [
        'Receive a clear summary of your personal data and how it is being used.',
        'See the identities of other companies or processors receiving your data (except authorized law-enforcement requests).',
      ],
      sourceLabel: 'DPDP Act, 2023 — Section 11',
    ),
    LegalTopic(
      id: 'right-correct-erase',
      section: LegalSectionType.rights,
      badge: 'SEC. 12',
      title: 'Right to Correction & Erasure',
      summary:
          'You can ask companies to fix wrong or outdated details, complete missing info, or delete data they no longer need.',
      keyPoints: [
        'Request updates if your name, phone, or email is inaccurate or misleading.',
        'Ask for erasure when your data is no longer needed for the original purpose (unless another law requires keeping it).',
      ],
      sourceLabel: 'DPDP Act, 2023 — Section 12',
    ),
    LegalTopic(
      id: 'right-grievance',
      section: LegalSectionType.rights,
      badge: 'SEC. 13',
      title: 'Right to Grievance Redressal',
      summary:
          'If a company mishandles your data or ignores a request, you have the right to complain and receive a timely response.',
      keyPoints: [
        'First contact the company\'s Grievance Officer or Contact Person.',
        'If unresolved, you may escalate your complaint to the Data Protection Board of India (DPBI).',
      ],
      sourceLabel: 'DPDP Act, 2023 — Section 13',
    ),
    LegalTopic(
      id: 'right-nominate',
      section: LegalSectionType.rights,
      badge: 'SEC. 14',
      title: 'Right to Nominate',
      summary:
          'You can choose a trusted person to exercise your data privacy rights on your behalf in the event of death or incapacity.',
      keyPoints: [
        'Protects your digital footprint and family access to important privacy requests.',
      ],
      sourceLabel: 'DPDP Act, 2023 — Section 14',
    ),
    LegalTopic(
      id: 'right-withdraw-consent',
      section: LegalSectionType.rights,
      badge: 'SEC. 6(4)',
      title: 'Right to Withdraw Consent',
      summary:
          'When you share data based on consent, withdrawing that consent should be just as easy as giving it.',
      keyPoints: [
        'Once withdrawn, the company must stop processing your data for that purpose (unless another law requires retention).',
      ],
      sourceLabel: 'DPDP Act, 2023 — Section 6(4)',
    ),

    // Responsibilities
    LegalTopic(
      id: 'resp-citizen',
      section: LegalSectionType.responsibilities,
      badge: 'CITIZEN · SEC. 15',
      title: 'Your Duties as a Data Principal',
      summary:
          'Along with strong rights, Section 15 of the DPDP Act outlines five simple, honest responsibilities for individuals.',
      keyPoints: [
        'Do not impersonate another person when submitting personal data.',
        'Do not hide important information when applying for government IDs or state documents.',
        'Do not file false or frivolous privacy complaints.',
        'Give only authentic, verifiable details when asking for corrections or erasure.',
        'Follow all applicable Indian laws while exercising your rights.',
      ],
      sourceLabel: 'DPDP Act, 2023 — Section 15',
    ),
    LegalTopic(
      id: 'resp-company',
      section: LegalSectionType.responsibilities,
      badge: 'ORGANIZATION',
      title: 'Responsibilities of Companies (Data Fiduciaries)',
      summary:
          'Organizations that collect your data carry the main legal duty to protect it—even if a user makes an honest mistake.',
      keyPoints: [
        'Collect only the personal data needed for the stated, lawful purpose.',
        'Use reasonable technical and security safeguards to prevent breaches.',
        'Notify affected users and authorities promptly if a personal data breach occurs.',
        'Delete personal data once the original purpose is fulfilled or consent is withdrawn.',
        'Provide an easy-to-find Grievance Officer contact for user complaints.',
      ],
      sourceLabel: 'DPDP Act, 2023 & CERT-In Directions',
    ),
  ];

  static const List<OfficialReference> _references = [
    OfficialReference(
      id: 'ref-meity-dp',
      name: 'MeitY Data Protection Framework',
      authority: 'Ministry of Electronics & Information Technology',
      url: 'https://www.meity.gov.in/data-protection-framework',
      purpose: 'Official portal for the DPDP Act, 2023, policy updates, and explanatory notices.',
    ),
    OfficialReference(
      id: 'ref-meity-rules',
      name: 'MeitY DPDP Rules, 2025',
      authority: 'Ministry of Electronics & Information Technology',
      url: 'https://www.meity.gov.in/data-protection/dpdp-rules-2025',
      purpose: 'Official implementation rules and notifications published by MeitY.',
    ),
    OfficialReference(
      id: 'ref-cert-in',
      name: 'CERT-In Cybersecurity Agency',
      authority: 'MeitY, Government of India',
      url: 'https://www.cert-in.org.in',
      purpose: 'Security advisories, vulnerability alerts, and mandatory incident reporting directions.',
    ),
    OfficialReference(
      id: 'ref-cybercrime',
      name: 'National Cyber Crime Reporting Portal',
      authority: 'Ministry of Home Affairs (I4C)',
      url: 'https://cybercrime.gov.in',
      purpose: 'File official cybercrime complaints online for financial fraud, phishing, and harassment.',
      helpline: '1930',
    ),
  ];

  List<LegalTopic> get allTopics => List.unmodifiable(_topics);

  List<LegalTopic> topicsBySection(LegalSectionType section) =>
      _topics.where((t) => t.section == section).toList();

  List<OfficialReference> get officialReferences =>
      List.unmodifiable(_references);
}
