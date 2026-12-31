import 'dart:math' as math;

import '../models/password_analysis.dart';

/// Evaluates password strength strictly on-device without storing input.
class PasswordAnalyzerService {
  static const List<String> _commonPatterns = [
    'password',
    '123456',
    'qwerty',
    'letmein',
    'admin',
    'welcome',
    'breach',
    'iloveyou',
  ];

  PasswordAnalysis analyze(String password) {
    if (password.isEmpty) {
      return const PasswordAnalysis(
        score: 0,
        entropyBits: 0,
        strength: PasswordStrength.weak,
        estimatedCrackTime: 'Instant',
        hasMinLength: false,
        hasUppercase: false,
        hasLowercase: false,
        hasDigit: false,
        hasSymbol: false,
        suggestions: ['Enter a password to evaluate its strength locally.'],
      );
    }

    final hasMinLength = password.length >= 12;
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(password);
    final hasDigit = RegExp(r'[0-9]').hasMatch(password);
    final hasSymbol = RegExp(r'[^A-Za-z0-9]').hasMatch(password);

    var poolSize = 0;
    if (hasLowercase) poolSize += 26;
    if (hasUppercase) poolSize += 26;
    if (hasDigit) poolSize += 10;
    if (hasSymbol) poolSize += 32;
    if (poolSize == 0) poolSize = 1;

    var entropy = password.length * (math.log(poolSize) / math.ln2);
    final lower = password.toLowerCase();
    final suggestions = <String>[];

    final matchesCommon = _commonPatterns.any(lower.contains);
    if (matchesCommon) {
      entropy = math.max(0, entropy - 28);
      suggestions.add('Avoid common words or keyboard sequences.');
    }

    final hasRepeatedRun = RegExp(r'(.)\1{2,}').hasMatch(password);
    if (hasRepeatedRun) {
      entropy = math.max(0, entropy - 12);
      suggestions.add('Avoid repeating the same character 3+ times.');
    }

    if (!hasMinLength) {
      suggestions.add('Use at least 12 characters (passphrases work great).');
    }
    if (!hasUppercase) {
      suggestions.add('Add uppercase letters to widen the character set.');
    }
    if (!hasLowercase) {
      suggestions.add('Add lowercase letters to widen the character set.');
    }
    if (!hasDigit) {
      suggestions.add('Include digits that are not years or birth dates.');
    }
    if (!hasSymbol) {
      suggestions.add('Include symbols such as !, #, @, or hyphens.');
    }

    final normalizedScore = (entropy / 90).clamp(0.0, 1.0);
    final PasswordStrength strength;
    if (entropy < 36) {
      strength = PasswordStrength.weak;
    } else if (entropy < 55) {
      strength = PasswordStrength.fair;
    } else if (entropy < 75) {
      strength = PasswordStrength.strong;
    } else {
      strength = PasswordStrength.veryStrong;
    }

    if (suggestions.isEmpty) {
      suggestions.add('Great hygiene — store it in a trusted password manager.');
    }

    return PasswordAnalysis(
      score: normalizedScore,
      entropyBits: entropy,
      strength: strength,
      estimatedCrackTime: _estimateCrackTime(entropy),
      hasMinLength: hasMinLength,
      hasUppercase: hasUppercase,
      hasLowercase: hasLowercase,
      hasDigit: hasDigit,
      hasSymbol: hasSymbol,
      suggestions: suggestions,
    );
  }

  String _estimateCrackTime(double entropyBits) {
    // Assumes ~10 billion offline guesses/sec (modern GPU benchmark order of magnitude).
    if (entropyBits < 30) return 'Under 1 second';
    if (entropyBits < 40) return 'Minutes to hours';
    if (entropyBits < 50) return 'Days to weeks';
    if (entropyBits < 62) return 'Months to years';
    if (entropyBits < 75) return 'Centuries';
    return 'Millions of years';
  }
}
