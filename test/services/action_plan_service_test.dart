import 'package:breachly/data/models/action_plan_item.dart';
import 'package:breachly/data/services/action_plan_service.dart';
import 'package:breachly/data/services/risk_assessment_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final riskService = RiskAssessmentService();
  final planService = ActionPlanService();

  group('ActionPlanService', () {
    test('returns starter plan when no evaluation exists yet', () {
      final items = planService.buildFromEvaluation(null);
      expect(items, isNotEmpty);
      expect(items.any((i) => i.priority == ActionPriority.urgent), isTrue);
    });

    test('prioritizes urgent actions ahead of high and routine', () {
      final questions = riskService.questions;
      final answers = <String, int>{
        questions[0].id: 2, // Urgent (+3)
        questions[1].id: 1, // Routine (+1)
        questions[2].id: 2, // Urgent (+3)
        questions[3].id: 0, // Safe (+0)
        questions[4].id: 1, // Routine (+1)
        questions[5].id: 1, // High (+2)
      };

      final evaluation = riskService.evaluate(answers);
      final items = planService.buildFromEvaluation(evaluation);

      expect(items.length, 5);
      expect(items.first.priority, ActionPriority.urgent);
      expect(items.last.priority, ActionPriority.routine);
    });
  });
}
