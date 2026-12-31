import '../../core/utils/validators.dart';
import '../models/breach_record.dart';
import '../models/security_tip.dart';

/// Offline sample breach service used until a remote breach API is connected.
class LocalBreachService {
  static final List<BreachRecord> _catalog = [
    BreachRecord(
      id: 'b-cloudcart',
      title: 'CloudCart Retail',
      domain: 'cloudcart.example',
      breachDate: DateTime(2025, 11, 14),
      severity: BreachSeverity.high,
      exposedAccounts: 1420000,
      dataClasses: const ['Email addresses', 'Hashed passwords', 'Billing names'],
      summary:
          'A misconfigured staging backup exposed customer profiles and salted password hashes.',
      recommendedAction:
          'Change your password on CloudCart and any service where you reused it.',
    ),
    BreachRecord(
      id: 'b-novastream',
      title: 'NovaStream Media',
      domain: 'novastream.example',
      breachDate: DateTime(2025, 8, 22),
      severity: BreachSeverity.medium,
      exposedAccounts: 680000,
      dataClasses: const ['Email addresses', 'Usernames', 'Watch history'],
      summary:
          'An API token leak allowed unauthorized export of subscriber email lists and metadata.',
      recommendedAction:
          'Watch for targeted phishing emails referencing your streaming account.',
    ),
    BreachRecord(
      id: 'b-finledger',
      title: 'FinLedger Portal',
      domain: 'finledger.example',
      breachDate: DateTime(2026, 2, 9),
      severity: BreachSeverity.critical,
      exposedAccounts: 315000,
      dataClasses: const ['Email addresses', 'Phone numbers', 'Security questions'],
      summary:
          'Attackers abused an unpatched portal endpoint to retrieve account recovery attributes.',
      recommendedAction:
          'Enable app-based 2FA immediately and reset recovery questions everywhere.',
    ),
    BreachRecord(
      id: 'b-pulsefit',
      title: 'PulseFit Tracker',
      domain: 'pulsefit.example',
      breachDate: DateTime(2024, 10, 3),
      severity: BreachSeverity.low,
      exposedAccounts: 94000,
      dataClasses: const ['Email addresses', 'Display names'],
      summary:
          'Public profile scraping exposed basic display names and newsletter email addresses.',
      recommendedAction:
          'Review privacy settings and disable public profile indexing if not needed.',
    ),
  ];

  static const Map<String, List<String>> _demoEmailMap = {
    'alex.demo@example.com': ['b-cloudcart', 'b-novastream'],
    'security@finledger.example': ['b-finledger', 'b-cloudcart'],
    'jordan@pulsefit.example': ['b-pulsefit'],
  };

  static const List<SecurityTip> securityTips = [
    SecurityTip(
      id: 'tip-password-manager',
      title: 'Use a unique password for every account',
      category: 'Credentials',
      description:
          'Reused passwords let a single breach unlock your email, banking, and social apps.',
      isChecklistItem: true,
    ),
    SecurityTip(
      id: 'tip-2fa',
      title: 'Enable app-based or passkey 2FA',
      category: 'Authentication',
      description:
          'Prefer authenticator apps or hardware passkeys over SMS codes whenever supported.',
      isChecklistItem: true,
    ),
    SecurityTip(
      id: 'tip-email-aliases',
      title: 'Separate primary email from shopping logins',
      category: 'Privacy',
      description:
          'Using aliases or a secondary inbox limits blast radius if a retail service leaks data.',
      isChecklistItem: true,
    ),
    SecurityTip(
      id: 'tip-updates',
      title: 'Keep Android & browser security updates current',
      category: 'Device',
      description:
          'Monthly patches close actively exploited vulnerabilities in WebView and OS services.',
      isChecklistItem: true,
    ),
    SecurityTip(
      id: 'tip-recovery',
      title: 'Review account recovery phones & backup codes',
      category: 'Authentication',
      description:
          'Store offline backup codes safely and remove old phone numbers you no longer control.',
      isChecklistItem: true,
    ),
    SecurityTip(
      id: 'tip-phishing',
      title: 'Verify sender domains before clicking breach alerts',
      category: 'Awareness',
      description:
          'Attackers often imitate breach notices to steal credentials; open the app directly instead.',
      isChecklistItem: false,
    ),
  ];

  List<BreachRecord> get recentBreaches => List.unmodifiable(_catalog);

  List<SecurityTip> get tips => securityTips;

  /// Checks an email address or domain against the local sample catalog.
  List<BreachRecord> checkTarget(String rawTarget) {
    final normalized = rawTarget.trim().toLowerCase();
    if (normalized.isEmpty) return const [];

    if (Validators.isValidEmail(normalized)) {
      final mappedIds = _demoEmailMap[normalized];
      if (mappedIds != null) {
        return _catalog.where((b) => mappedIds.contains(b.id)).toList();
      }
      final domain = normalized.split('@').last;
      return _catalog.where((b) => b.domain == domain).toList();
    }

    return _catalog
        .where(
          (b) =>
              b.domain == normalized ||
              b.domain.contains(normalized) ||
              b.title.toLowerCase().contains(normalized),
        )
        .toList();
  }
}
