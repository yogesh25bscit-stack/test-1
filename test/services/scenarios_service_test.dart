import 'package:breachly/data/services/scenarios_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = ScenariosService();

  group('ScenariosService', () {
    test('every scenario has both safe and unsafe choices with explanations',
        () {
      final scenarios = service.allScenarios;
      expect(scenarios.length, greaterThanOrEqualTo(4));

      for (final scenario in scenarios) {
        expect(scenario.title.trim(), isNotEmpty);
        expect(scenario.situation.trim(), isNotEmpty);
        expect(scenario.lesson.trim(), isNotEmpty);
        expect(scenario.choices.any((c) => c.isSafe), isTrue);
        expect(scenario.choices.any((c) => !c.isSafe), isTrue);
        for (final choice in scenario.choices) {
          expect(choice.label.trim(), isNotEmpty);
          expect(choice.explanation.trim(), isNotEmpty);
        }
      }
    });
  });
}
