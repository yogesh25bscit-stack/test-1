import '../models/awareness_topic.dart';

/// Educational, plain-language content for the Data Breach Awareness section.
class AwarenessContentService {
  static const List<AwarenessItem> _items = [
    // Overview
    AwarenessItem(
      id: 'ov-what',
      category: AwarenessCategory.overview,
      title: 'What is a data breach?',
      summary:
          'A data breach happens when private information—like your email, password, phone number, or card details—is viewed, copied, or stolen by someone who should not have access.',
      example:
          'Think of a hotel keeping guest details in a locked filing cabinet. If someone breaks into the office and takes photos of those folders, that is just like a data breach.',
      takeaway:
          'A breach is usually not your fault—it often happens at a company that stores your account.',
      iconKey: 'shield',
    ),
    AwarenessItem(
      id: 'ov-exposed-vs-hacked',
      category: AwarenessCategory.overview,
      title: 'Exposed vs. actively hacked',
      summary:
          'Not every breach means a thief targeted you personally. Sometimes data is accidentally left open online, while other times attackers break in deliberately.',
      example:
          'An online shop accidentally forgets to put a password on its backup folder. Even before scammers notice, customer emails and order names may already be exposed.',
      takeaway:
          'Even accidental leaks matter because scammers often collect and trade exposed lists later.',
      iconKey: 'visibility',
    ),

    // Causes
    AwarenessItem(
      id: 'ca-weak-passwords',
      category: AwarenessCategory.causes,
      title: 'Weak or reused passwords',
      summary:
          'Simple passwords are easy to guess, and reusing the same password across apps lets one leaked login unlock many other accounts.',
      example:
          'If someone uses "Riya@2004" for both a shopping app and their email, a breach at the shopping app can let attackers sign straight into their inbox.',
      takeaway: 'Every important account should have its own strong password.',
      iconKey: 'password',
    ),
    AwarenessItem(
      id: 'ca-phishing',
      category: AwarenessCategory.causes,
      title: 'Phishing messages & fake links',
      summary:
          'Scammers send emails, SMS texts, or chat messages pretending to be a bank, delivery service, or workplace to trick people into sharing logins.',
      example:
          'You receive a text saying "Your parcel is held—verify within 2 hours." Clicking the link opens a look-alike page that secretly captures your login and OTP.',
      takeaway: 'Never enter passwords through urgent links—open the official app directly.',
      iconKey: 'phishing',
    ),
    AwarenessItem(
      id: 'ca-misconfig',
      category: AwarenessCategory.causes,
      title: 'Human mistakes & misconfiguration',
      summary:
          'Staff can accidentally send files to the wrong person, lose an unlocked laptop, or leave cloud storage open to the public internet.',
      example:
          'A clinic uploads patient invoices to a cloud folder and forgets to switch sharing from "Anyone with the link" to "Private."',
      takeaway: 'Good security limits who can see data and removes files that are no longer needed.',
      iconKey: 'cloud',
    ),
    AwarenessItem(
      id: 'ca-outdated',
      category: AwarenessCategory.causes,
      title: 'Outdated apps & unpatched software',
      summary:
          'Hackers actively look for known bugs in older phones, browsers, and company servers that have not installed security updates.',
      example:
          'A small business skips installing a free website update for six months. Attackers use a known bug from that update to copy its customer database.',
      takeaway: 'Security updates fix real weak spots—install them promptly.',
      iconKey: 'update',
    ),

    // Effects
    AwarenessItem(
      id: 'ef-identity-theft',
      category: AwarenessCategory.effects,
      title: 'Account takeover & identity theft',
      summary:
          'With your email, password, or personal details, criminals can hijack your accounts, lock you out, or impersonate you online.',
      example:
          'An attacker resets a user\'s social media password, messages their friends asking for urgent money, and changes the recovery phone number.',
      takeaway: 'Turn on two-factor authentication so a stolen password alone is not enough.',
      iconKey: 'person_alert',
    ),
    AwarenessItem(
      id: 'ef-financial',
      category: AwarenessCategory.effects,
      title: 'Financial loss & unauthorized charges',
      summary:
          'If card numbers or banking details leak, scammers may make small test purchases or drain accounts before you notice.',
      example:
          'After a ticketing website breach, a customer sees three unknown food-delivery charges on their credit card statement late at night.',
      takeaway: 'Enable bank transaction alerts and review statements regularly.',
      iconKey: 'wallet',
    ),
    AwarenessItem(
      id: 'ef-scams',
      category: AwarenessCategory.effects,
      title: 'Targeted spam & convincing scams',
      summary:
          'When scammers know your name, phone number, or past orders, their fake calls and phishing emails sound much more believable.',
      example:
          'A caller greets you by full name and mentions the exact headphones you ordered last week, asking you to read out a "refund OTP."',
      takeaway: 'Real support teams never ask for your password or OTP.',
      iconKey: 'phone_alert',
    ),
    AwarenessItem(
      id: 'ef-privacy',
      category: AwarenessCategory.effects,
      title: 'Privacy loss & stress',
      summary:
          'Beyond money, exposed addresses, health details, or private messages can feel invasive and take weeks of effort to clean up.',
      example:
          'A student\'s phone number from a leaked contest form gets added to spam lists, causing dozens of unwanted calls every day.',
      takeaway: 'Share only the minimum information an app truly needs.',
      iconKey: 'privacy',
    ),

    // Prevention
    AwarenessItem(
      id: 'pr-passwords',
      category: AwarenessCategory.prevention,
      title: 'Use unique, long passwords',
      summary:
          'Combine random words or use a trusted password manager so you never reuse a password across different apps and websites.',
      example:
          'Instead of "Sam12345", use a memorable passphrase like "Cobalt-Mango!River-48" or let a password manager generate one for you.',
      takeaway: 'Length beats complicated short passwords every time.',
      iconKey: 'key',
    ),
    AwarenessItem(
      id: 'pr-2fa',
      category: AwarenessCategory.prevention,
      title: 'Turn on 2FA or passkeys',
      summary:
          'Two-factor authentication adds a second lock—like an authenticator code, fingerprint, or passkey—even if someone steals your password.',
      example:
          'When a stranger tries signing in from another city, your phone blocks them because they do not have your authenticator code.',
      takeaway: 'Enable 2FA first on your email, banking, and social accounts.',
      iconKey: 'two_fa',
    ),
    AwarenessItem(
      id: 'pr-check-links',
      category: AwarenessCategory.prevention,
      title: 'Pause before clicking links or sharing OTPs',
      summary:
          'Check the sender address carefully, stay calm during urgent warnings, and verify requests directly inside the official app or website.',
      example:
          'A message claims to be from your bank using "bank-help-verify.xyz". You ignore the link, open your real banking app, and confirm there is no issue.',
      takeaway: 'Urgency is a classic scam tactic—take 10 seconds to double-check.',
      iconKey: 'verify',
    ),
    AwarenessItem(
      id: 'pr-updates',
      category: AwarenessCategory.prevention,
      title: 'Keep devices & apps updated',
      summary:
          'Automatic OS and browser updates close security holes quietly in the background without requiring technical effort.',
      example:
          'Enabling automatic Android security updates patches a newly discovered browser flaw before scammers can use it widely.',
      takeaway: 'Keep auto-updates turned on and restart your phone when prompted.',
      iconKey: 'check_device',
    ),
    AwarenessItem(
      id: 'pr-rights',
      category: AwarenessCategory.prevention,
      title: 'Monitor breaches & know your rights',
      summary:
          'Check whether your email appeared in past leaks, delete unused accounts, and ask companies to correct or erase unnecessary personal data.',
      example:
          'You check an old email in BREACHLY, spot an outdated retail breach, change your reused password, and email the store to close your old account.',
      takeaway: 'Less stored data means fewer places where your identity can leak.',
      iconKey: 'rights',
    ),
  ];

  static const List<AwarenessQuizQuestion> _quizQuestions = [
    AwarenessQuizQuestion(
      id: 'q1',
      question: 'Why is reusing the same password across apps risky?',
      options: [
        'It makes your phone battery drain faster',
        'One leaked app can unlock your other accounts too',
        'Apps delete duplicate passwords automatically',
      ],
      correctIndex: 1,
      explanation:
          'Attackers test leaked email + password pairs across many popular services ("credential stuffing").',
    ),
    AwarenessQuizQuestion(
      id: 'q2',
      question:
          'You get an urgent text saying your account will close in 1 hour with a login link. What is the safest move?',
      options: [
        'Tap the link quickly and enter your password',
        'Reply to the text with your OTP to prove identity',
        'Ignore the link and open the official app directly',
      ],
      correctIndex: 2,
      explanation:
          'Scammers create fake urgency to rush you onto look-alike phishing pages. Always verify directly in the official app.',
    ),
    AwarenessQuizQuestion(
      id: 'q3',
      question:
          'Which extra layer best protects your account even if your password leaks?',
      options: [
        'Writing your password in a group chat',
        'App-based two-factor authentication (2FA) or passkeys',
        'Using your birth year at the end of the password',
      ],
      correctIndex: 1,
      explanation:
          '2FA or passkeys require a second verification step on your device, blocking attackers who only have your password.',
    ),
    AwarenessQuizQuestion(
      id: 'q4',
      question: 'What is the first step after learning your account was in a breach?',
      options: [
        'Change that password immediately (and anywhere you reused it)',
        'Do nothing because it already happened',
        'Share the breach notice with all your passwords included',
      ],
      correctIndex: 0,
      explanation:
          'Updating the compromised password right away—and anywhere else you used it—quickly shuts out attackers.',
    ),
  ];

  List<AwarenessItem> get allItems => List.unmodifiable(_items);

  List<AwarenessItem> itemsByCategory(AwarenessCategory category) =>
      _items.where((item) => item.category == category).toList();

  List<AwarenessQuizQuestion> get quizQuestions =>
      List.unmodifiable(_quizQuestions);
}
