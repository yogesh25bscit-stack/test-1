import 'package:breachly/data/models/legal_awareness.dart';
import 'package:breachly/data/services/legal_awareness_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = LegalAwarenessService();

  group('LegalAwarenessService', () {
    test('covers Indian laws, privacy rights, and responsibilities', () {
      final laws = service.topicsBySection(LegalSectionType.laws);
      final rights = service.topicsBySection(LegalSectionType.rights);
      final responsibilities =
          service.topicsBySection(LegalSectionType.responsibilities);

      expect(laws, isNotEmpty);
      expect(rights.length, greaterThanOrEqualTo(4));
      expect(responsibilities.length, greaterThanOrEqualTo(2));

      for (final topic in service.allTopics) {
        expect(topic.summary.trim(), isNotEmpty);
        expect(topic.keyPoints, isNotEmpty);
        expect(topic.sourceLabel.trim(), isNotEmpty);
      }
    });

    test('lists verified official government portals and 1930 helpline', () {
      final refs = service.officialReferences;
      expect(refs, isNotEmpty);
      for (final ref in refs) {
        expect(ref.url.startsWith('https://'), isTrue);
        expect(
          ref.url.contains('.gov.in') || ref.url.contains('.org.in'),
          isTrue,
        );
      }
      expect(refs.any((r) => r.helpline == '1930'), isTrue);
    });
  });
}
