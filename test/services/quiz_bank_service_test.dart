import 'package:breachly/data/models/quiz_models.dart';
import 'package:breachly/data/services/quiz_bank_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final bank = QuizBankService();

  group('QuizBankService', () {
    test('contains at least 50 valid multiple-choice questions', () {
      final questions = bank.allQuestions;
      expect(questions.length, greaterThanOrEqualTo(50));

      final ids = <String>{};
      for (final q in questions) {
        expect(ids.add(q.id), isTrue, reason: 'Duplicate ID: ${q.id}');
        expect(q.options.length, 4);
        expect(q.correctIndex, inInclusiveRange(0, 3));
        expect(q.question.trim(), isNotEmpty);
        expect(q.explanation.trim(), isNotEmpty);
      }
    });

    test('QuizResult computes percentage and grade accurately', () {
      final result = QuizResult(
        id: 'test-1',
        score: 9,
        total: 10,
        completedAt: DateTime(2026, 12, 31),
        modeLabel: 'Quick 10',
      );
      expect(result.percentage, 90);
      expect(result.grade, 'Excellent');
    });
  });
}
