import 'package:breachly/data/models/risk_assessment.dart';
import 'package:breachly/data/services/risk_assessment_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = RiskAssessmentService();

  group('RiskAssessmentService', () {
    test('returns Low Risk when safest answers are selected', () {
      final answers = {
        for (final q in service.questions) q.id: 0,
      };
      final result = service.evaluate(answers);
      expect(result.level, RiskLevel.low);
      expect(result.totalPoints, 0);
      expect(result.riskPercent, 0);
      expect(result.breakdown.length, service.questions.length);
    });

    test('returns Critical Attention when highest-risk answers are selected',
        () {
      final answers = {
        for (final q in service.questions) q.id: q.options.length - 1,
      };
      final result = service.evaluate(answers);
      expect(result.level, RiskLevel.criticalAttention);
      expect(result.totalPoints, result.maxPoints);
      expect(result.riskPercent, 100);
      expect(result.recommendations.length, service.questions.length);
    });

    test('returns Moderate or High Risk for mixed answers', () {
      final answers = <String, int>{};
      for (var i = 0; i < service.questions.length; i++) {
        answers[service.questions[i].id] = i.isEven ? 0 : 2;
      }
      final result = service.evaluate(answers);
      expect(
        result.level,
        anyOf(RiskLevel.moderate, RiskLevel.high),
      );
      expect(result.riskPercent, inInclusiveRange(25, 74));
    });
  });
}
