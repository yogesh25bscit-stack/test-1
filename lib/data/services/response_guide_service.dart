import '../models/response_step.dart';

/// Step-by-step incident response guide for users whose personal
/// information has been exposed or compromised.
class ResponseGuideService {
  static const List<ResponseStep> _steps = [
    ResponseStep(
      id: 'resp-1',
      stepNumber: 1,
      urgency: ResponseUrgency.immediate,
      title: 'Stay calm & confirm what leaked',
      summary:
          'Check which service notified you and exactly what information was exposed (email, password, phone, card, or ID).',
      actions: [
        'Open the official app or website directly instead of clicking links in emails or SMS.',
        'Check your email in BREACHLY or official breach notices.',
        'Save screenshots of any suspicious alerts or messages as evidence.',
      ],
      tip: 'Scammers often send fake breach emails—verify the sender carefully before acting.',
    ),
    ResponseStep(
      id: 'resp-2',
      stepNumber: 2,
      urgency: ResponseUrgency.immediate,
      title: 'Change the affected password right away',
      summary:
          'Update the password on the compromised account immediately so attackers are locked out.',
      actions: [
        'Pick a long, unique password (12+ characters) or passphrase.',
        'If you reused that same password anywhere else (especially email or banking), change those too.',
        'Sign out of all active devices and browser sessions.',
      ],
      tip: 'Protect your primary email first—it can be used to reset all your other accounts.',
    ),
    ResponseStep(
      id: 'resp-3',
      stepNumber: 3,
      urgency: ResponseUrgency.immediate,
      title: 'Turn on Two-Factor Authentication (2FA)',
      summary:
          'Add a second lock so even a stolen password cannot let someone sign in.',
      actions: [
        'Enable an authenticator app or passkey on email, banking, and social accounts.',
        'Save your backup recovery codes offline in a safe place.',
        'Remove any old phone numbers or recovery emails you do not recognize.',
      ],
      tip: 'App-based 2FA or passkeys are safer than SMS codes.',
    ),
    ResponseStep(
      id: 'resp-4',
      stepNumber: 4,
      urgency: ResponseUrgency.within24Hours,
      title: 'Protect your bank & cards',
      summary:
          'If payment details, UPI, or card numbers may be exposed, act quickly to prevent financial loss.',
      actions: [
        'Temporarily freeze or block affected cards using your bank\'s official app.',
        'Review recent statements for small unknown "test" charges.',
        'Enable instant SMS/app transaction alerts and lower unused spending limits.',
      ],
      tip: 'If money was stolen in India, call 1930 immediately to help freeze fraudulent transfers.',
    ),
    ResponseStep(
      id: 'resp-5',
      stepNumber: 5,
      urgency: ResponseUrgency.within24Hours,
      title: 'Report the incident officially',
      summary:
          'File a formal report if you experienced fraud, identity theft, account takeover, or harassment.',
      actions: [
        'In India, submit a complaint at cybercrime.gov.in or call Helpline 1930 for financial fraud.',
        'Keep transaction IDs, URLs, phone numbers, and screenshots ready.',
        'If a company mishandled your data, contact their Grievance Officer first.',
      ],
      tip: 'Faster reporting increases the chances of stopping unauthorized transactions.',
    ),
    ResponseStep(
      id: 'resp-6',
      stepNumber: 6,
      urgency: ResponseUrgency.within24Hours,
      title: 'Check connected apps & devices',
      summary:
          'Malicious extensions or unknown permissions can keep exposing data even after a password reset.',
      actions: [
        'Revoke unused third-party app access inside your Google, Apple, or social settings.',
        'Remove suspicious browser extensions and run a device security scan.',
        'Check email forwarding rules to make sure messages are not being secretly copied.',
      ],
      tip: 'Install pending Android and browser security updates before signing back in.',
    ),
    ResponseStep(
      id: 'resp-7',
      stepNumber: 7,
      urgency: ResponseUrgency.followUp,
      title: 'Watch for follow-up phishing & scams',
      summary:
          'Scammers often contact breach victims using their leaked name, phone number, or order details.',
      actions: [
        'Be suspicious of unexpected "refund," "KYC," or "account locked" calls and texts.',
        'Never read out OTPs, PINs, or passwords to anyone over the phone.',
        'Warn family or close contacts if your email or social account was taken over.',
      ],
      tip: 'Real banks and support teams never ask for your OTP or password.',
    ),
    ResponseStep(
      id: 'resp-8',
      stepNumber: 8,
      urgency: ResponseUrgency.followUp,
      title: 'Reduce your future exposure',
      summary:
          'Shrink your digital footprint so future leaks affect as little of your life as possible.',
      actions: [
        'Delete old accounts you no longer use and request data erasure where available.',
        'Use a password manager to keep every login unique.',
        'Re-check your email periodically and keep your BREACHLY checklist updated.',
      ],
      tip: 'Under India\'s DPDP Act, 2023, you have the right to ask companies to correct or erase unnecessary personal data.',
    ),
  ];

  List<ResponseStep> get allSteps => List.unmodifiable(_steps);

  List<ResponseStep> stepsByUrgency(ResponseUrgency urgency) =>
      _steps.where((s) => s.urgency == urgency).toList();
}
