enum PasswordStrength {
  weak,
  fair,
  strong,
  veryStrong,
}

extension PasswordStrengthX on PasswordStrength {
  String get label {
    switch (this) {
      case PasswordStrength.weak:
        return 'Weak';
      case PasswordStrength.fair:
        return 'Fair';
      case PasswordStrength.strong:
        return 'Strong';
      case PasswordStrength.veryStrong:
        return 'Very Strong';
    }
  }
}

class PasswordAnalysis {
  const PasswordAnalysis({
    required this.score,
    required this.entropyBits,
    required this.strength,
    required this.estimatedCrackTime,
    required this.hasMinLength,
    required this.hasUppercase,
    required this.hasLowercase,
    required this.hasDigit,
    required this.hasSymbol,
    required this.suggestions,
  });

  /// Normalized score from 0.0 to 1.0.
  final double score;
  final double entropyBits;
  final PasswordStrength strength;
  final String estimatedCrackTime;
  final bool hasMinLength;
  final bool hasUppercase;
  final bool hasLowercase;
  final bool hasDigit;
  final bool hasSymbol;
  final List<String> suggestions;
}
