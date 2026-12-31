import '../models/learning_module.dart';

/// Offline Cybersecurity Learning Center covering 5 essential safety topics.
class LearningCenterService {
  static const List<LearningModule> _modules = [
    LearningModule(
      id: 'lm-passwords',
      category: LearningCategory.passwords,
      title: 'Password Security Basics',
      readMinutes: 3,
      summary:
          'Strong, unique passwords stop a single website breach from unlocking your email, bank, and social accounts.',
      doList: [
        'Use 12+ character passphrases combining random words, numbers, and symbols.',
        'Use a unique password for every important account (a password manager helps).',
        'Enable app-based 2FA or passkeys on your email and financial apps.',
      ],
      dontList: [
        'Do not reuse the same password across multiple apps or sites.',
        'Do not use names, phone numbers, birth years, or "123456".',
        'Do not save passwords in plain notes or group chats.',
      ],
    ),
    LearningModule(
      id: 'lm-phishing',
      category: LearningCategory.phishing,
      title: 'Spotting Phishing & Scams',
      readMinutes: 4,
      summary:
          'Phishing attacks imitate trusted banks, delivery apps, or government offices to trick you into sharing logins or OTPs.',
      doList: [
        'Check the sender email address or domain spelling carefully.',
        'Pause on urgent warnings and verify inside the official app directly.',
        'Report suspicious messages and block unknown scam callers.',
      ],
      dontList: [
        'Do not tap shortened or unexpected links promising prizes or "account fixes".',
        'Do not share OTPs, PINs, or passwords over calls, SMS, or WhatsApp.',
        'Do not download unknown attachments from strangers.',
      ],
    ),
    LearningModule(
      id: 'lm-banking',
      category: LearningCategory.banking,
      title: 'Safe Online Banking & UPI',
      readMinutes: 4,
      summary:
          'Simple habits protect your bank balance, cards, and UPI apps from skimming, fake support calls, and unauthorized transfers.',
      doList: [
        'Turn on instant SMS and app alerts for every transaction.',
        'Set sensible daily spending limits on debit/credit cards and UPI.',
        'Call 1930 immediately if you notice unauthorized financial fraud in India.',
      ],
      dontList: [
        'Do not enter your UPI PIN to "receive" money—PINs are only for sending.',
        'Do not do online banking on unsecured public Wi-Fi without protection.',
        'Do not install remote screen-sharing apps requested by unknown callers.',
      ],
    ),
    LearningModule(
      id: 'lm-social',
      category: LearningCategory.socialMedia,
      title: 'Social Media Privacy',
      readMinutes: 3,
      summary:
          'Oversharing personal details helps scammers guess passwords, craft convincing phishing messages, or impersonate you.',
      doList: [
        'Switch personal accounts to private and review follower requests.',
        'Turn on login alerts and two-factor authentication on social apps.',
        'Periodically review tagged photos and connected third-party apps.',
      ],
      dontList: [
        'Do not post photos of IDs, boarding passes, home addresses, or bank cards.',
        'Do not accept friend requests from duplicate accounts of people you know.',
        'Do not answer viral quizzes that ask for pet names or childhood details.',
      ],
    ),
    LearningModule(
      id: 'lm-mobile',
      category: LearningCategory.mobile,
      title: 'Mobile Device Security',
      readMinutes: 3,
      summary:
          'Your phone holds your OTPs, email, banking, and photos—keeping it locked and updated protects everything inside.',
      doList: [
        'Use a strong screen lock (PIN/passcode + biometrics) with auto-lock enabled.',
        'Install Android OS and app updates promptly from official stores.',
        'Review app permissions and remove camera, mic, or SMS access you do not need.',
      ],
      dontList: [
        'Do not install APK files from untrusted websites or forwarded chat links.',
        'Do not leave your phone unlocked or unattended in public places.',
        'Do not stay connected to random open Wi-Fi hotspots automatically.',
      ],
    ),
  ];

  List<LearningModule> get allModules => List.unmodifiable(_modules);

  List<LearningModule> byCategory(LearningCategory category) =>
      _modules.where((m) => m.category == category).toList();
}
