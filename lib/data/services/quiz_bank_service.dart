import '../models/quiz_models.dart';

/// 50-question cybersecurity quiz bank covering passwords, phishing,
/// banking/UPI, social media, mobile security, breaches, and Indian law.
class QuizBankService {
  static const List<QuizQuestion> _questions = [
    // 1–10: Passwords & Authentication
    QuizQuestion(
      id: 'q01',
      category: 'Passwords',
      question: 'What makes a password strongest against guessing attacks?',
      options: [
        'Your name with your birth year',
        'A long unique passphrase of 12+ characters',
        'A short 6-character word with an exclamation mark',
        'Reusing one complex password everywhere',
      ],
      correctIndex: 1,
      explanation:
          'Length and uniqueness dramatically increase the number of guesses an attacker needs.',
    ),
    QuizQuestion(
      id: 'q02',
      category: 'Passwords',
      question: 'Why is password reuse risky?',
      options: [
        'Websites delete reused passwords',
        'One leaked site can unlock your other accounts',
        'It slows down your Wi-Fi speed',
        'It drains your phone battery',
      ],
      correctIndex: 1,
      explanation:
          'Attackers use credential stuffing to test leaked email-password pairs across many apps.',
    ),
    QuizQuestion(
      id: 'q03',
      category: 'Passwords',
      question: 'What is the safest place to store dozens of unique passwords?',
      options: [
        'A trusted password manager',
        'A public notes link',
        'A WhatsApp group with yourself',
        'On a sticky note attached to your monitor',
      ],
      correctIndex: 0,
      explanation:
          'Password managers encrypt your logins and generate strong unique passwords automatically.',
    ),
    QuizQuestion(
      id: 'q04',
      category: 'Authentication',
      question: 'What does 2FA (Two-Factor Authentication) add to your account?',
      options: [
        'A second password that is identical',
        'A second verification step beyond your password',
        'Automatic email forwarding',
        'Faster photo uploads',
      ],
      correctIndex: 1,
      explanation:
          'Even if someone steals your password, they still need the second factor to sign in.',
    ),
    QuizQuestion(
      id: 'q05',
      category: 'Authentication',
      question: 'Which 2FA method is generally safer than SMS codes?',
      options: [
        'Authenticator app or hardware passkey',
        'Using your phone number as your password',
        'Posting a security question publicly',
        'Disabling login alerts',
      ],
      correctIndex: 0,
      explanation:
          'Authenticator apps and passkeys are not vulnerable to SIM-swap or SMS interception attacks.',
    ),
    QuizQuestion(
      id: 'q06',
      category: 'Passwords',
      question: 'What should you do first if your email password leaks?',
      options: [
        'Wait a few months to see what happens',
        'Change your email password immediately and enable 2FA',
        'Delete your Wi-Fi router',
        'Share the breach email on social media with your password',
      ],
      correctIndex: 1,
      explanation:
          'Your email can reset almost every other account, so secure it immediately.',
    ),
    QuizQuestion(
      id: 'q07',
      category: 'Passwords',
      question: 'Which of these is the weakest password?',
      options: [
        'Cobalt-Mango!River-48',
        '12345678',
        'J9#pL2@vQ7!x',
        'Green$Train49Cloud',
      ],
      correctIndex: 1,
      explanation:
          '"12345678" is one of the first passwords tried by every automated guessing tool.',
    ),
    QuizQuestion(
      id: 'q08',
      category: 'Authentication',
      question: 'What are backup recovery codes used for?',
      options: [
        'Sharing with friends for group logins',
        'Regaining access if you lose your 2FA device',
        'Speeding up app downloads',
        'Blocking spam emails',
      ],
      correctIndex: 1,
      explanation:
          'Store recovery codes safely offline in case your phone or authenticator is lost.',
    ),
    QuizQuestion(
      id: 'q09',
      category: 'Passwords',
      question: 'What is "credential stuffing"?',
      options: [
        'Automatically testing leaked logins on many websites',
        'Updating passwords every month',
        'Using biometrics to unlock a phone',
        'Encrypting files on a USB drive',
      ],
      correctIndex: 0,
      explanation:
          'Bots replay stolen email-password pairs across banking, shopping, and social platforms.',
    ),
    QuizQuestion(
      id: 'q10',
      category: 'Passwords',
      question: 'Should you share your password with a coworker or friend by chat?',
      options: [
        'Yes, if you trust them',
        'No — chats can be leaked, forwarded, or hacked',
        'Only if you type it in all caps',
        'Only on public Wi-Fi',
      ],
      correctIndex: 1,
      explanation:
          'Plain-text passwords in chat logs remain exposed long after the conversation ends.',
    ),

    // 11–20: Phishing & Scams
    QuizQuestion(
      id: 'q11',
      category: 'Phishing',
      question: 'What is phishing?',
      options: [
        'A type of Wi-Fi upgrade',
        'Tricking people into revealing sensitive info via fake messages',
        'Backing up photos to the cloud',
        'Installing official security updates',
      ],
      correctIndex: 1,
      explanation:
          'Phishing impersonates trusted brands or people to steal passwords, OTPs, or money.',
    ),
    QuizQuestion(
      id: 'q12',
      category: 'Phishing',
      question: 'Which sign strongly suggests a phishing message?',
      options: [
        'Urgent threats like "Account closes in 1 hour!"',
        'A message asking you to check the official app directly',
        'No links or requests for personal info',
        'Your own saved contact notes',
      ],
      correctIndex: 0,
      explanation:
          'Scammers create panic and urgency so you click before thinking carefully.',
    ),
    QuizQuestion(
      id: 'q13',
      category: 'Phishing',
      question: 'What is "smishing"?',
      options: [
        'Phishing carried out through SMS text messages',
        'Updating apps on Android',
        'Locking a phone with fingerprint',
        'Deleting browser cookies',
      ],
      correctIndex: 0,
      explanation:
          'Smishing uses deceptive text messages with fake links or urgent OTP requests.',
    ),
    QuizQuestion(
      id: 'q14',
      category: 'Phishing',
      question: 'What is "vishing"?',
      options: [
        'Voice-call phishing where scammers impersonate banks or officials',
        'Video editing software',
        'A safe way to share passwords',
        'A browser privacy setting',
      ],
      correctIndex: 0,
      explanation:
          'Vishing uses phone calls to pressure victims into sharing OTPs or transferring money.',
    ),
    QuizQuestion(
      id: 'q15',
      category: 'Phishing',
      question: 'You receive an email claiming you won a lottery you never entered. What should you do?',
      options: [
        'Pay the small processing fee',
        'Send your bank details to claim it',
        'Ignore, delete, or report it as spam',
        'Forward it to 10 friends',
      ],
      correctIndex: 2,
      explanation:
          'Unexpected prize messages are classic scams designed to steal fees or personal data.',
    ),
    QuizQuestion(
      id: 'q16',
      category: 'Phishing',
      question: 'How can you safely verify a bank alert email?',
      options: [
        'Tap the link inside the email',
        'Reply with your card PIN',
        'Open your official bank app directly instead of using the link',
        'Call the number written in the suspicious email',
      ],
      correctIndex: 2,
      explanation:
          'Opening the official app avoids fake look-alike websites completely.',
    ),
    QuizQuestion(
      id: 'q17',
      category: 'Phishing',
      question: 'Which web address is most likely a fake impersonation site?',
      options: [
        'https://www.cert-in.org.in',
        'https://cybercrime.gov.in',
        'http://mybank-verify-login-help.xyz',
        'https://www.meity.gov.in',
      ],
      correctIndex: 2,
      explanation:
          'Fake sites often use hyphens, extra words, unencrypted http://, and unusual domains.',
    ),
    QuizQuestion(
      id: 'q18',
      category: 'Phishing',
      question: 'Why should you be cautious with unexpected email attachments?',
      options: [
        'They can contain malware or hidden scripts',
        'They always improve phone storage',
        'They speed up typing',
        'They automatically enable 2FA',
      ],
      correctIndex: 0,
      explanation:
          'Opening unknown attachments can infect your device or steal stored credentials.',
    ),
    QuizQuestion(
      id: 'q19',
      category: 'Phishing',
      question: 'What should you do if you accidentally typed your password on a fake site?',
      options: [
        'Do nothing and hope nobody notices',
        'Change your password immediately on the real site and enable 2FA',
        'Turn off airplane mode',
        'Uninstall your clock app',
      ],
      correctIndex: 1,
      explanation:
          'Acting quickly locks attackers out before they can reuse your credentials.',
    ),
    QuizQuestion(
      id: 'q20',
      category: 'Phishing',
      question: 'Will a genuine bank or government agency ever ask for your OTP over a call?',
      options: [
        'Yes, every week',
        'No — never share your OTP with anyone',
        'Only during holidays',
        'Only if they know your name',
      ],
      correctIndex: 1,
      explanation:
          'Legitimate organizations never ask you to read out OTPs, PINs, or passwords.',
    ),

    // 21–28: Online Banking & UPI
    QuizQuestion(
      id: 'q21',
      category: 'Online Banking',
      question: 'When do you need to enter your UPI PIN?',
      options: [
        'To receive a refund',
        'To claim a prize',
        'Only to send money or check balance',
        'To read an SMS',
      ],
      correctIndex: 2,
      explanation:
          'Entering your UPI PIN on a collect request authorizes money to leave your account.',
    ),
    QuizQuestion(
      id: 'q22',
      category: 'Online Banking',
      question: 'What is the national helpline number in India to report financial cyber fraud quickly?',
      options: [
        '1930',
        '1000',
        '9999',
        '1234',
      ],
      correctIndex: 0,
      explanation:
          'Calling 1930 quickly helps authorities attempt to freeze fraudulent transfers.',
    ),
    QuizQuestion(
      id: 'q23',
      category: 'Online Banking',
      question: 'Why should you enable instant SMS/app transaction alerts?',
      options: [
        'To spot unauthorized charges immediately',
        'To increase phone brightness',
        'To skip passwords',
        'To make apps larger',
      ],
      correctIndex: 0,
      explanation:
          'Instant alerts let you freeze a compromised card before larger losses occur.',
    ),
    QuizQuestion(
      id: 'q24',
      category: 'Online Banking',
      question: 'Is it safe to do online banking on open, unsecured public Wi-Fi?',
      options: [
        'Yes, always completely safe',
        'No — avoid sensitive banking on unsecured public Wi-Fi',
        'Only if someone sits next to you',
        'Only with your screen brightness at 100%',
      ],
      correctIndex: 1,
      explanation:
          'Use mobile data or a trusted secure network for banking and payment tasks.',
    ),
    QuizQuestion(
      id: 'q25',
      category: 'Online Banking',
      question: 'What should you do if an unknown caller asks you to install a screen-sharing app for "bank support"?',
      options: [
        'Install it immediately',
        'Refuse and hang up — it is a common banking scam',
        'Share your debit card CVV too',
        'Read out all your SMS messages',
      ],
      correctIndex: 1,
      explanation:
          'Screen-sharing apps let scammers watch you enter PINs, passwords, and OTPs live.',
    ),
    QuizQuestion(
      id: 'q26',
      category: 'Online Banking',
      question: 'What is "card skimming"?',
      options: [
        'Secretly copying card details at a tampered ATM or checkout page',
        'Checking your account balance',
        'Setting a daily spending limit',
        'Canceling an unused card',
      ],
      correctIndex: 0,
      explanation:
          'Skimmers steal card numbers and CVVs to make unauthorized purchases later.',
    ),
    QuizQuestion(
      id: 'q27',
      category: 'Online Banking',
      question: 'Why is setting a daily spending limit on cards helpful?',
      options: [
        'It limits maximum loss if card details are stolen',
        'It disables your phone camera',
        'It blocks official bank updates',
        'It slows down Wi-Fi',
      ],
      correctIndex: 0,
      explanation:
          'Lower limits cap financial damage while still covering everyday purchases.',
    ),
    QuizQuestion(
      id: 'q28',
      category: 'Online Banking',
      question: 'What should you do first if you notice an unknown test charge on your card?',
      options: [
        'Freeze or block the card in the official bank app and dispute it',
        'Wait until next year to check again',
        'Share a photo of the card online',
        'Disable transaction alerts',
      ],
      correctIndex: 0,
      explanation:
          'Small test charges often confirm a card is active before larger fraudulent spending.',
    ),

    // 29–35: Social Media Privacy
    QuizQuestion(
      id: 'q29',
      category: 'Social Media',
      question: 'Which detail should you avoid posting publicly on social media?',
      options: [
        'Photos of your favorite sunset',
        'Your ID card, boarding pass, or home address',
        'A book review',
        'A landscape drawing',
      ],
      correctIndex: 1,
      explanation:
          'IDs, tickets, and addresses can be used for identity theft or targeted scams.',
    ),
    QuizQuestion(
      id: 'q30',
      category: 'Social Media',
      question: 'A friend sends a new request from a duplicate account asking for money. What is safest?',
      options: [
        'Send the money immediately',
        'Call your friend on their real saved phone number to verify',
        'Share your UPI PIN',
        'Post your bank statement',
      ],
      correctIndex: 1,
      explanation:
          'Impersonators clone profile photos to scam friends into quick money transfers.',
    ),
    QuizQuestion(
      id: 'q31',
      category: 'Social Media',
      question: 'Why can viral quizzes asking for your pet\'s name or birth city be risky?',
      options: [
        'They reveal common password/security-question answers',
        'They recharge your phone too fast',
        'They update Android automatically',
        'They delete spam messages',
      ],
      correctIndex: 0,
      explanation:
          'Attackers harvest personal trivia to guess passwords and account-recovery answers.',
    ),
    QuizQuestion(
      id: 'q32',
      category: 'Social Media',
      question: 'What does switching a social account to "Private" help control?',
      options: [
        'Who can see your posts and follower details',
        'Your phone screen size',
        'Your mobile carrier signal',
        'Your battery capacity',
      ],
      correctIndex: 0,
      explanation:
          'Limiting visibility reduces scraping, impersonation, and oversharing risks.',
    ),
    QuizQuestion(
      id: 'q33',
      category: 'Social Media',
      question: 'Why should you periodically review connected third-party apps on social accounts?',
      options: [
        'To revoke access from old or unused apps that still read your data',
        'To make your wallpaper brighter',
        'To remove your lock screen',
        'To increase SMS costs',
      ],
      correctIndex: 0,
      explanation:
          'Unused third-party apps expand your attack surface if they are later breached.',
    ),
    QuizQuestion(
      id: 'q34',
      category: 'Social Media',
      question: 'What should you do if you see an unknown login in your social account settings?',
      options: [
        'Sign out of that session, change your password, and turn on 2FA',
        'Ignore it completely',
        'Accept every new friend request',
        'Turn off login alerts',
      ],
      correctIndex: 0,
      explanation:
          'Ending unknown sessions immediately cuts off unauthorized access.',
    ),
    QuizQuestion(
      id: 'q35',
      category: 'Social Media',
      question: 'What is "oversharing" in cybersecurity?',
      options: [
        'Posting too much personal info that scammers can exploit',
        'Backing up contacts safely',
        'Using dark mode at night',
        'Enabling app updates',
      ],
      correctIndex: 0,
      explanation:
          'Even small personal clues combined together help scammers impersonate or target you.',
    ),

    // 36–42: Mobile Security
    QuizQuestion(
      id: 'q36',
      category: 'Mobile Security',
      question: 'Why is installing unknown APK files from forwarded chat links risky?',
      options: [
        'They can contain malware that steals OTPs, contacts, and banking data',
        'They always improve battery life',
        'They automatically lock your SIM',
        'They replace Android with a safer OS',
      ],
      correctIndex: 0,
      explanation:
          'Unofficial APKs bypass store security scans and can abuse powerful permissions.',
    ),
    QuizQuestion(
      id: 'q37',
      category: 'Mobile Security',
      question: 'What protects your phone best if it is lost or stolen?',
      options: [
        'No screen lock for convenience',
        'A strong PIN/passcode plus biometrics and auto-lock',
        'Writing your unlock code on the phone case',
        'Leaving Bluetooth always open',
      ],
      correctIndex: 1,
      explanation:
          'A strong lock screen keeps strangers out of your email, banking, and OTP messages.',
    ),
    QuizQuestion(
      id: 'q38',
      category: 'Mobile Security',
      question: 'Why should you install Android OS and browser updates promptly?',
      options: [
        'They patch known security vulnerabilities hackers exploit',
        'They remove your saved photos',
        'They disable 2FA',
        'They make passwords shorter',
      ],
      correctIndex: 0,
      explanation:
          'Security patches close real bugs that malware and attackers actively target.',
    ),
    QuizQuestion(
      id: 'q39',
      category: 'Mobile Security',
      question: 'If a simple flashlight app requests access to your SMS and Contacts, what should you do?',
      options: [
        'Grant everything quickly',
        'Deny those unnecessary permissions or uninstall the app',
        'Share your email password with it',
        'Turn off your screen lock',
      ],
      correctIndex: 1,
      explanation:
          'Apps should only request permissions directly needed for their stated feature.',
    ),
    QuizQuestion(
      id: 'q40',
      category: 'Mobile Security',
      question: 'What is "SIM swapping"?',
      options: [
        'Tricking a telecom provider into moving your number to a scammer\'s SIM',
        'Changing your phone wallpaper',
        'Enabling Wi-Fi calling',
        'Using two ringtones',
      ],
      correctIndex: 0,
      explanation:
          'A sudden loss of mobile signal can be a sign of SIM swapping targeting SMS OTPs.',
    ),
    QuizQuestion(
      id: 'q41',
      category: 'Mobile Security',
      question: 'Should you keep auto-connect turned on for random open Wi-Fi hotspots?',
      options: [
        'Yes, it is always safe',
        'No — attackers can set up fake public hotspots',
        'Only while typing bank passwords',
        'Only when your battery is below 10%',
      ],
      correctIndex: 1,
      explanation:
          'Disable auto-connect so your phone does not silently join untrusted networks.',
    ),
    QuizQuestion(
      id: 'q42',
      category: 'Mobile Security',
      question: 'Where is the safest place to download Android apps?',
      options: [
        'Official app stores (like Google Play)',
        'Unknown links in group chats',
        'Pop-up ads promising free paid apps',
        'Unverified SMS attachments',
      ],
      correctIndex: 0,
      explanation:
          'Official stores apply security scanning, developer verification, and update controls.',
    ),

    // 43–50: Data Breaches & Indian Data Protection Law
    QuizQuestion(
      id: 'q43',
      category: 'Data Breaches',
      question: 'What is a data breach?',
      options: [
        'When private data is accessed, copied, or exposed without authorization',
        'When you restart your phone',
        'When an app changes its color theme',
        'When you turn on airplane mode',
      ],
      correctIndex: 0,
      explanation:
          'Breaches expose personal details like emails, passwords, phone numbers, or IDs.',
    ),
    QuizQuestion(
      id: 'q44',
      category: 'Data Breaches',
      question: 'What does "human error / misconfiguration" mean in a breach?',
      options: [
        'Accidentally leaving a database or cloud folder open to the public',
        'Enabling strong encryption',
        'Using a password manager',
        'Turning on 2FA',
      ],
      correctIndex: 0,
      explanation:
          'Many real-world leaks happen due to mistakes, not just elite hackers.',
    ),
    QuizQuestion(
      id: 'q45',
      category: 'Legal Awareness',
      question: 'Which Indian law specifically governs digital personal data protection?',
      options: [
        'Digital Personal Data Protection (DPDP) Act, 2023',
        'Motor Vehicles Act',
        'Copyright Amendment Act only',
        'Traffic Signals Act',
      ],
      correctIndex: 0,
      explanation:
          'The DPDP Act, 2023 sets out consent, company obligations, and citizen privacy rights in India.',
    ),
    QuizQuestion(
      id: 'q46',
      category: 'Legal Awareness',
      question: 'Under India\'s DPDP Act, what right lets you ask a company to fix wrong or delete unneeded data?',
      options: [
        'Right to Correction and Erasure (Section 12)',
        'Right to Free Wi-Fi',
        'Right to Unlimited Storage',
        'Right to Share Passwords',
      ],
      correctIndex: 0,
      explanation:
          'Section 12 lets individuals correct inaccurate data and request erasure when no longer needed.',
    ),
    QuizQuestion(
      id: 'q47',
      category: 'Legal Awareness',
      question: 'Which agency is India\'s national nodal agency for cybersecurity incident response?',
      options: [
        'CERT-In (Indian Computer Emergency Response Team)',
        'Local Weather Bureau',
        'Railway Ticketing Office',
        'Tourism Board',
      ],
      correctIndex: 0,
      explanation:
          'CERT-In operates under MeitY to track vulnerabilities and respond to cyber incidents.',
    ),
    QuizQuestion(
      id: 'q48',
      category: 'Legal Awareness',
      question: 'What is the official Indian government portal to report cybercrime online?',
      options: [
        'cybercrime.gov.in',
        'freecash-help.xyz',
        'unknown-link.info',
        'random-chat.net',
      ],
      correctIndex: 0,
      explanation:
          'cybercrime.gov.in is the Ministry of Home Affairs\' official reporting portal.',
    ),
    QuizQuestion(
      id: 'q49',
      category: 'Legal Awareness',
      question: 'Which section of India\'s IT Act, 2000 (amended 2008) penalizes identity theft?',
      options: [
        'Section 66C',
        'Section 1',
        'Section 999',
        'Section 0',
      ],
      correctIndex: 0,
      explanation:
          'Section 66C addresses fraudulent or dishonest use of another person\'s password, signature, or ID.',
    ),
    QuizQuestion(
      id: 'q50',
      category: 'Legal Awareness',
      question: 'Which of the following is a citizen duty (Section 15) under the DPDP Act, 2023?',
      options: [
        'Do not impersonate another person or file false complaints',
        'Share your OTP with callers',
        'Reuse the same password everywhere',
        'Disable all security updates',
      ],
      correctIndex: 0,
      explanation:
          'Section 15 requires individuals to act truthfully, avoid impersonation, and not file frivolous complaints.',
    ),
  ];

  List<QuizQuestion> get allQuestions => List.unmodifiable(_questions);

  List<QuizQuestion> takeQuestions(int count) {
    final safeCount = count.clamp(1, _questions.length);
    return _questions.take(safeCount).toList();
  }
}
