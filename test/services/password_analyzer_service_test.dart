import 'package:breachly/data/models/password_analysis.dart';
import 'package:breachly/data/services/password_analyzer_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final analyzer = PasswordAnalyzerService();

  group('PasswordAnalyzerService', () {
    test('marks empty password as weak with zero entropy', () {
      final result = analyzer.analyze('');
      expect(result.strength, PasswordStrength.weak);
      expect(result.entropyBits, 0);
      expect(result.score, 0);
    });

    test('penalizes common password pattern', () {
      final result = analyzer.analyze('Password123!');
      expect(result.suggestions,
          contains('Avoid common words or keyboard sequences.'));
    });

    test('rates long mixed password as strong or very strong', () {
      final result = analyzer.analyze('Tr0ub4d!x#River92_Q');
      expect(
        result.strength,
        anyOf(PasswordStrength.strong, PasswordStrength.veryStrong),
      );
      expect(result.hasMinLength, isTrue);
      expect(result.hasUppercase, isTrue);
      expect(result.hasLowercase, isTrue);
      expect(result.hasDigit, isTrue);
      expect(result.hasSymbol, isTrue);
    });
  });
}
