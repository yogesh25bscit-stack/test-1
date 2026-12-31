import '../models/breach_record.dart';
import '../models/breach_type.dart';

/// Offline educational catalog covering major types of data breaches.
class BreachTypesService {
  static const List<BreachTypeInfo> _types = [
    BreachTypeInfo(
      id: 'type-password-leaks',
      title: 'Password Leaks',
      shortLabel: 'Passwords',
      severity: BreachSeverity.high,
      iconKey: 'password',
      whatItIs:
          'A password leak happens when login emails, usernames, and passwords (plain or weakly protected) from a website or app are exposed or stolen.',
      howItHappens: [
        'Attackers break into a service that stores passwords poorly.',
        'Credential lists are dumped online and reused across other apps.',
        'Users enter passwords into fake phishing login pages.',
      ],
      example:
          'A gaming forum leaks 200,000 email-password pairs. Criminals automatically test those same logins on email, shopping, and banking apps.',
      exposedData: ['Email addresses', 'Usernames', 'Passwords / hashes'],
      warningSigns: [
        'Unexpected sign-in alerts or password-reset emails.',
        'Friends receive strange messages sent from your account.',
        'Your email shows up in a known breach report.',
      ],
      whatToDo: [
        'Change the leaked password immediately—and anywhere you reused it.',
        'Turn on app-based two-factor authentication (2FA) or passkeys.',
        'Use a password manager to create unique passwords for every site.',
      ],
    ),
    BreachTypeInfo(
      id: 'type-financial-exposure',
      title: 'Financial Data Exposure',
      shortLabel: 'Financial',
      severity: BreachSeverity.critical,
      iconKey: 'financial',
      whatItIs:
          'Financial data exposure occurs when credit or debit card details, bank account numbers, payment tokens, or billing records are leaked to unauthorized parties.',
      howItHappens: [
        'Checkout pages are tampered with to copy card details ("skimming").',
        'Payment databases or invoice backups are left exposed.',
        'Scammers trick customers into sharing card numbers or bank OTPs.',
      ],
      example:
          'An online ticket store is hit with malicious checkout code that silently copies card numbers and CVVs for two weeks before being spotted.',
      exposedData: [
        'Card numbers',
        'Billing addresses',
        'Bank account info',
        'Purchase history',
      ],
      warningSigns: [
        'Small unknown "test" charges on your bank or card statement.',
        'Alerts for purchases you did not make.',
        'Unexpected calls claiming to verify a blocked card.',
      ],
      whatToDo: [
        'Freeze or cancel the affected card through your bank\'s official app.',
        'Dispute unauthorized transactions right away.',
        'Enable instant SMS/app transaction alerts on every account.',
      ],
    ),
    BreachTypeInfo(
      id: 'type-identity-theft',
      title: 'Identity Theft',
      shortLabel: 'Identity',
      severity: BreachSeverity.critical,
      iconKey: 'identity',
      whatItIs:
          'Identity theft happens when stolen personal details—such as your full name, address, date of birth, or government ID—are used to pretend to be you.',
      howItHappens: [
        'HR, healthcare, education, or government portals leak ID records.',
        'Personal details from several smaller leaks are combined into one profile.',
        'Lost or copied documents are reused by scammers to open accounts.',
      ],
      example:
          'A leaked rental application exposes a tenant\'s ID number and address. Scammers use those details to apply for a fake loan or mobile SIM card.',
      exposedData: [
        'Full name & DOB',
        'Home address',
        'Phone numbers',
        'Government ID numbers',
      ],
      warningSigns: [
        'Bills, credit cards, or loan notices for accounts you never opened.',
        'Sudden drop in credit score or unexpected OTPs for new services.',
        'Your phone suddenly loses network signal (possible SIM swap).',
      ],
      whatToDo: [
        'Contact your bank, telecom provider, or credit bureau to place a fraud alert.',
        'Report identity misuse to your local cybercrime authority.',
        'Limit how widely you share ID copies and watermark scanned documents.',
      ],
    ),
    BreachTypeInfo(
      id: 'type-unauthorized-access',
      title: 'Unauthorized Access',
      shortLabel: 'Access',
      severity: BreachSeverity.high,
      iconKey: 'unauthorized',
      whatItIs:
          'Unauthorized access occurs when someone enters an account, app, device, or company system without permission—even without breaking a database publicly.',
      howItHappens: [
        'Stolen login tokens or browser cookies bypass password checks.',
        'Shared office accounts or former employees still have active access.',
        'Malware or unlocked devices let strangers open saved apps.',
      ],
      example:
          'A user installs a shady browser extension that steals their active session cookie, allowing an attacker to read their cloud drive without knowing the password.',
      exposedData: [
        'Private messages',
        'Cloud files',
        'Account settings',
        'Recovery details',
      ],
      warningSigns: [
        'Active sessions from unfamiliar cities, browsers, or devices.',
        'Files, forwarding rules, or recovery emails changed without your action.',
        'Sent emails or posts you do not remember creating.',
      ],
      whatToDo: [
        'Sign out of all active devices from your account security settings.',
        'Reset your password and revoke suspicious third-party app permissions.',
        'Check mail-forwarding rules and remove unknown recovery numbers.',
      ],
    ),
    BreachTypeInfo(
      id: 'type-ransomware-extortion',
      title: 'Ransomware & Extortion Leaks',
      shortLabel: 'Ransomware',
      severity: BreachSeverity.critical,
      iconKey: 'ransomware',
      whatItIs:
          'Attackers infect an organization\'s systems, lock important files, and threaten to publish stolen customer data online unless money is paid.',
      howItHappens: [
        'An employee opens a malicious attachment or infected download.',
        'Attackers enter via an unpatched server or remote desktop tool.',
        'Files are quietly copied out before the ransom note appears.',
      ],
      example:
          'A hospital\'s appointment system is locked overnight, and attackers threaten to release patient contact lists if no payment is made.',
      exposedData: [
        'Internal records',
        'Customer contact lists',
        'Private documents',
      ],
      warningSigns: [
        'Official outage notices from a service explaining a "cyber incident."',
        'Delayed customer support followed by a formal data-breach email.',
      ],
      whatToDo: [
        'Follow official breach notices from the affected organization only.',
        'Reset passwords on the affected service and watch for targeted scams.',
      ],
    ),
    BreachTypeInfo(
      id: 'type-accidental-exposure',
      title: 'Accidental Data Exposure',
      shortLabel: 'Accidental',
      severity: BreachSeverity.medium,
      iconKey: 'accidental',
      whatItIs:
          'Sensitive information becomes visible to the public because of human error rather than a sophisticated cyberattack.',
      howItHappens: [
        'Cloud storage buckets or shared folders are left set to "Public."',
        'Spreadsheets containing customer emails are sent to the wrong recipient.',
        'Old test backups containing real records are left online.',
      ],
      example:
          'A delivery startup accidentally exposes a test server holding customer names and drop-off addresses with no login required.',
      exposedData: [
        'Email addresses',
        'Names & phone numbers',
        'Order or ticket logs',
      ],
      warningSigns: [
        'Increased spam emails tied to a specific service you used.',
        'A company announcing a "misconfigured database" incident.',
      ],
      whatToDo: [
        'Watch for phishing messages referencing that service.',
        'Delete old accounts you no longer use and request data removal if desired.',
      ],
    ),
  ];

  List<BreachTypeInfo> get allTypes => List.unmodifiable(_types);

  List<BreachTypeInfo> bySeverity(BreachSeverity severity) =>
      _types.where((t) => t.severity == severity).toList();
}
