import 'package:breachly/data/models/learning_module.dart';
import 'package:breachly/data/services/learning_center_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = LearningCenterService();

  group('LearningCenterService', () {
    test('covers all 5 requested cybersecurity learning topics', () {
      for (final category in LearningCategory.values) {
        final modules = service.byCategory(category);
        expect(modules, isNotEmpty, reason: '$category should have a module');
        for (final module in modules) {
          expect(module.title.trim(), isNotEmpty);
          expect(module.summary.trim(), isNotEmpty);
          expect(module.doList, isNotEmpty);
          expect(module.dontList, isNotEmpty);
        }
      }
    });
  });
}
