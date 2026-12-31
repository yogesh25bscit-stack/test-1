import 'package:breachly/data/models/breach_record.dart';
import 'package:breachly/data/services/breach_types_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = BreachTypesService();

  group('BreachTypesService', () {
    test('includes all 4 core requested breach types with complete details', () {
      final titles = service.allTypes.map((t) => t.title).toSet();
      expect(
        titles,
        containsAll([
          'Password Leaks',
          'Financial Data Exposure',
          'Identity Theft',
          'Unauthorized Access',
        ]),
      );

      for (final type in service.allTypes) {
        expect(type.whatItIs.trim(), isNotEmpty);
        expect(type.howItHappens, isNotEmpty);
        expect(type.example.trim(), isNotEmpty);
        expect(type.exposedData, isNotEmpty);
        expect(type.warningSigns, isNotEmpty);
        expect(type.whatToDo, isNotEmpty);
      }
    });

    test('filters breach types accurately by severity', () {
      final critical = service.bySeverity(BreachSeverity.critical);
      expect(critical, isNotEmpty);
      expect(
        critical.every((t) => t.severity == BreachSeverity.critical),
        isTrue,
      );

      final high = service.bySeverity(BreachSeverity.high);
      expect(high, isNotEmpty);
      expect(
        high.every((t) => t.severity == BreachSeverity.high),
        isTrue,
      );
    });
  });
}
