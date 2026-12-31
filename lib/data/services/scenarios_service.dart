import '../models/security_scenario.dart';

/// Interactive real-world cybersecurity decision scenarios.
class ScenariosService {
  static const List<SecurityScenario> _scenarios = [
    SecurityScenario(
      id: 'sc-kyc-sms',
      category: 'Phishing',
      title: 'Urgent Bank KYC SMS',
      situation:
          'You receive an SMS: "Your bank account will be blocked in 2 hours. Tap http://bank-kyc-help.xyz to update KYC now."',
      choices: [
        ScenarioChoice(
          label: 'Tap the link and enter your net banking login',
          isSafe: false,
          explanation:
              'Unsafe: The web address is suspicious and creates fake urgency. Scammers use look-alike pages to steal your banking login and OTP.',
        ),
        ScenarioChoice(
          label: 'Ignore the link and check directly inside your official bank app',
          isSafe: true,
          explanation:
              'Safe: Opening the official app directly confirms whether any KYC action is actually needed without exposing your credentials.',
        ),
        ScenarioChoice(
          label: 'Reply with your account number to ask if it is real',
          isSafe: false,
          explanation:
              'Unsafe: Replying confirms your number is active and shares sensitive banking details with a potential scammer.',
        ),
      ],
      lesson: 'Urgent links are a classic scam tactic—always verify inside official apps.',
    ),
    SecurityScenario(
      id: 'sc-upi-collect',
      category: 'Online Banking',
      title: 'Fake Marketplace Refund via UPI',
      situation:
          'A buyer on a classifieds app says they sent you ₹2,000 by mistake and asks you to enter your UPI PIN to "receive the refund."',
      choices: [
        ScenarioChoice(
          label: 'Decline the request — you never need a PIN to receive money',
          isSafe: true,
          explanation:
              'Safe: UPI PINs are strictly for sending money out of your account. Declining protects your balance instantly.',
        ),
        ScenarioChoice(
          label: 'Enter your UPI PIN to accept the incoming payment',
          isSafe: false,
          explanation:
              'Unsafe: Entering your UPI PIN actually authorizes money to leave your bank account immediately.',
        ),
      ],
      lesson: 'Never enter your UPI PIN or share an OTP to receive a refund or prize.',
    ),
    SecurityScenario(
      id: 'sc-breach-notice',
      category: 'Passwords',
      title: 'Reused Password After a Store Breach',
      situation:
          'An online clothing store announces a password breach. You used the exact same password there and on your primary email.',
      choices: [
        ScenarioChoice(
          label: 'Ignore it since the store is not your bank',
          isSafe: false,
          explanation:
              'Unsafe: Attackers test leaked email + password pairs on email, shopping, and banking apps ("credential stuffing").',
        ),
        ScenarioChoice(
          label: 'Change both passwords to unique ones and enable 2FA on email',
          isSafe: true,
          explanation:
              'Safe: Updating reused passwords immediately—and adding 2FA to your inbox—shuts attackers out of every connected account.',
        ),
      ],
      lesson: 'One breached password threatens every account that reuses it.',
    ),
    SecurityScenario(
      id: 'sc-duplicate-friend',
      category: 'Social Media',
      title: 'Duplicate Friend Account Asking for Money',
      situation:
          'A friend you already follow sends a new friend request and immediately messages: "Lost my phone, send ₹3,000 urgently to this number."',
      choices: [
        ScenarioChoice(
          label: 'Send the money right away to help out',
          isSafe: false,
          explanation:
              'Unsafe: Impersonators copy profile photos to create fake accounts and trick friends into quick transfers.',
        ),
        ScenarioChoice(
          label: 'Call your friend on their real saved number to verify first',
          isSafe: true,
          explanation:
              'Safe: Verifying through a separate trusted channel quickly reveals impersonation scams before you lose money.',
        ),
      ],
      lesson: 'Always double-check urgent money requests using a known phone number.',
    ),
    SecurityScenario(
      id: 'sc-shady-apk',
      category: 'Mobile Security',
      title: 'Forwarded "Free Movie App" APK Link',
      situation:
          'Someone in a large group chat forwards an APK download link promising free premium movies, asking you to allow "Install unknown apps."',
      choices: [
        ScenarioChoice(
          label: 'Install it quickly to try the app',
          isSafe: false,
          explanation:
              'Unsafe: Unverified APK files can contain malware that steals OTPs, contacts, banking logins, and personal photos.',
        ),
        ScenarioChoice(
          label: 'Skip the APK and only install apps from official app stores',
          isSafe: true,
          explanation:
              'Safe: Official stores scan apps for malware and enforce stricter permission controls on Android devices.',
        ),
      ],
      lesson: 'Avoid sideloading unknown APKs forwarded through chat apps.',
    ),
  ];

  List<SecurityScenario> get allScenarios => List.unmodifiable(_scenarios);
}
