import 'package:breachly/data/models/response_step.dart';
import 'package:breachly/data/services/response_guide_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = ResponseGuideService();

  group('ResponseGuideService', () {
    test('provides ordered steps across all urgency phases', () {
      final steps = service.allSteps;
      expect(steps.length, greaterThanOrEqualTo(6));

      for (var i = 0; i < steps.length; i++) {
        expect(steps[i].stepNumber, i + 1);
        expect(steps[i].title.trim(), isNotEmpty);
        expect(steps[i].summary.trim(), isNotEmpty);
        expect(steps[i].actions, isNotEmpty);
        expect(steps[i].tip.trim(), isNotEmpty);
      }

      for (final urgency in ResponseUrgency.values) {
        expect(service.stepsByUrgency(urgency), isNotEmpty);
      }
    });
  });
}
