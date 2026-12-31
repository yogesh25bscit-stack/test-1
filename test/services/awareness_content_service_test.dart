import 'package:breachly/data/models/awareness_topic.dart';
import 'package:breachly/data/services/awareness_content_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = AwarenessContentService();

  group('AwarenessContentService', () {
    test('provides lessons with examples across all 4 categories', () {
      for (final category in AwarenessCategory.values) {
        final items = service.itemsByCategory(category);
        expect(items, isNotEmpty, reason: '$category should not be empty');
        for (final item in items) {
          expect(item.summary.trim(), isNotEmpty);
          expect(item.example.trim(), isNotEmpty);
          expect(item.takeaway.trim(), isNotEmpty);
        }
      }
    });

    test('provides valid quiz questions and answer indices', () {
      final questions = service.quizQuestions;
      expect(questions.length, greaterThanOrEqualTo(3));
      for (final q in questions) {
        expect(q.options.length, greaterThanOrEqualTo(2));
        expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
        expect(q.explanation.trim(), isNotEmpty);
      }
    });
  });
}
