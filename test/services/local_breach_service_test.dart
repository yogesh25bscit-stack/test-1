import 'package:breachly/data/services/local_breach_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = LocalBreachService();

  group('LocalBreachService', () {
    test('finds breaches for known demo email', () {
      final matches = service.checkTarget('alex.demo@example.com');
      expect(matches, isNotEmpty);
      expect(matches.length, 2);
    });

    test('returns empty list for clean email', () {
      final matches = service.checkTarget('nobody@clean.example.org');
      expect(matches, isEmpty);
    });

    test('finds breaches by domain lookup', () {
      final matches = service.checkTarget('finledger.example');
      expect(matches.map((b) => b.id), contains('b-finledger'));
    });

    test('returns empty list for blank query', () {
      expect(service.checkTarget('   '), isEmpty);
    });
  });
}
