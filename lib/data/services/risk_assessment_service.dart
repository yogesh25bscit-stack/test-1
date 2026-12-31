import '../models/risk_assessment.dart';

/// Evaluates everyday digital security habits and produces a transparent
/// Low, Moderate, High, or Critical Attention risk report.
class RiskAssessmentService {
  static const List<RiskQuestion> _questions = [
    RiskQuestion(
      id: 'ra-passwords',
      category: 'Passwords',
      question: 'How do you manage passwords across your apps and websites?',
      options: [
        RiskOption(
          label: 'Unique strong password for every account (or password manager)',
          points: 0,
          reason: 'One breach cannot unlock your other accounts.',
        ),
        RiskOption(
          label: 'A few variations of passwords for important apps',
          points: 2,
          reason: 'Predictable variations are often guessed quickly.',
        ),
        RiskOption(
          label: 'I reuse the same 1–2 passwords almost everywhere',
          points: 3,
          reason: 'Reused passwords let attackers take over multiple accounts at once.',
        ),
      ],
      recommendation:
          'Switch to unique, 12+ character passwords—or a trusted password manager—starting with email and banking.',
    ),
    RiskQuestion(
      id: 'ra-2fa',
      category: 'Authentication',
      question: 'Do you use Two-Factor Authentication (2FA) or passkeys?',
      options: [
        RiskOption(
          label: 'Yes, authenticator app or passkeys on key accounts',
          points: 0,
          reason: 'Strong second-factor protection blocks stolen passwords.',
        ),
        RiskOption(
          label: 'Only SMS codes on some accounts',
          points: 1,
          reason: 'Better than passwords alone, though app-based 2FA is safer.',
        ),
        RiskOption(
          label: 'No, I only use passwords',
          points: 3,
          reason: 'Anyone with your password can sign straight into your account.',
        ),
      ],
      recommendation:
          'Enable app-based 2FA or passkeys on your primary email, banking, and social accounts.',
    ),
    RiskQuestion(
      id: 'ra-links',
      category: 'Phishing',
      question: 'How do you handle urgent emails, SMS, or WhatsApp links?',
      options: [
        RiskOption(
          label: 'I never tap urgent links—I open the official app directly',
          points: 0,
          reason: 'Safest habit against phishing and fake login pages.',
        ),
        RiskOption(
          label: 'I check the sender, though sometimes I still tap',
          points: 1,
          reason: 'Look-alike domains can still trick careful readers.',
        ),
        RiskOption(
          label: 'I usually click quickly to see what the alert says',
          points: 3,
          reason: 'Urgent links are one of the top causes of stolen logins and OTPs.',
        ),
      ],
      recommendation:
          'Pause for 10 seconds on urgent alerts and verify directly inside the official app or website.',
    ),
    RiskQuestion(
      id: 'ra-updates',
      category: 'Device Security',
      question: 'How often do you install phone, app, and browser updates?',
      options: [
        RiskOption(
          label: 'Auto-updates are on and installed promptly',
          points: 0,
          reason: 'Known security flaws are patched quickly.',
        ),
        RiskOption(
          label: 'I update every few months when reminded',
          points: 1,
          reason: 'Delayed updates leave known bugs open for longer.',
        ),
        RiskOption(
          label: 'I usually skip or postpone updates',
          points: 3,
          reason: 'Attackers actively target unpatched software and browsers.',
        ),
      ],
      recommendation:
          'Turn on automatic OS, browser, and app updates to close vulnerabilities quietly.',
    ),
    RiskQuestion(
      id: 'ra-breach-history',
      category: 'Exposure',
      question: 'Has your email or account appeared in a breach or suspicious alert?',
      options: [
        RiskOption(
          label: 'No known breaches or suspicious logins',
          points: 0,
          reason: 'No immediate exposure reported.',
        ),
        RiskOption(
          label: 'Yes, in the past—and I changed my passwords',
          points: 1,
          reason: 'Good recovery! Continue monitoring periodically.',
        ),
        RiskOption(
          label: 'Yes, or I am seeing unknown alerts and have not acted yet',
          points: 3,
          reason: 'Unresolved breaches leave accounts actively vulnerable.',
        ),
      ],
      recommendation:
          'Change compromised passwords immediately, sign out of all sessions, and follow the Response Guide.',
    ),
    RiskQuestion(
      id: 'ra-sharing',
      category: 'Privacy',
      question: 'How careful are you when sharing OTPs, card info, or ID copies?',
      options: [
        RiskOption(
          label: 'I never share OTPs and share ID copies only when required',
          points: 0,
          reason: 'Minimizes identity theft and financial fraud risk.',
        ),
        RiskOption(
          label: 'I sometimes send ID photos on chat apps for convenience',
          points: 2,
          reason: 'Unencrypted or forgotten copies can be forwarded or leaked.',
        ),
        RiskOption(
          label: 'I have shared OTPs/PINs or card details over phone or chat',
          points: 3,
          reason: 'Sharing OTPs or card info creates immediate financial risk.',
        ),
      ],
      recommendation:
          'Never share OTPs or PINs with anyone. Watermark and delete unneeded ID copies.',
    ),
  ];

  List<RiskQuestion> get questions => List.unmodifiable(_questions);

  int get maxPossiblePoints => _questions.fold<int>(
        0,
        (sum, q) =>
            sum +
            q.options
                .map((o) => o.points)
                .reduce((a, b) => a > b ? a : b),
      );

  /// Transparently scores the user's selected option indices.
  /// Thresholds:
  /// - 0..24%  -> Low Risk
  /// - 25..49% -> Moderate Risk
  /// - 50..74% -> High Risk
  /// - 75..100% -> Critical Attention
  RiskEvaluation evaluate(Map<String, int> selectedOptionIndices) {
    var total = 0;
    final breakdown = <RiskBreakdownItem>[];
    final recommendations = <String>[];

    for (final question in _questions) {
      final index = selectedOptionIndices[question.id] ?? 0;
      final clampedIndex = index.clamp(0, question.options.length - 1);
      final option = question.options[clampedIndex];
      total += option.points;
      breakdown.add(
        RiskBreakdownItem(
          question: question,
          selectedOption: option,
          recommendation: question.recommendation,
        ),
      );
      if (option.points >= 2) {
        recommendations.add(question.recommendation);
      }
    }

    final maxPts = maxPossiblePoints;
    final percent = maxPts == 0 ? 0 : ((total / maxPts) * 100).round();

    final RiskLevel level;
    if (percent < 25) {
      level = RiskLevel.low;
    } else if (percent < 50) {
      level = RiskLevel.moderate;
    } else if (percent < 75) {
      level = RiskLevel.high;
    } else {
      level = RiskLevel.criticalAttention;
    }

    if (recommendations.isEmpty) {
      recommendations.add(
        'Maintain your strong habits: keep auto-updates on and review your email exposure periodically.',
      );
    }

    return RiskEvaluation(
      totalPoints: total,
      maxPoints: maxPts,
      level: level,
      breakdown: breakdown,
      recommendations: recommendations,
    );
  }
}
