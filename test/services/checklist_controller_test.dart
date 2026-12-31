import 'package:breachly/presentation/controllers/checklist_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChecklistController', () {
    test('calculates progress automatically when toggling tasks', () async {
      final controller = ChecklistController();
      final total = controller.totalCount;
      expect(total, greaterThan(0));
      expect(controller.completedCount, 0);
      expect(controller.progressPercent, 0);

      final firstId = controller.tasks.first.id;
      await controller.toggleTask(firstId);
      expect(controller.completedCount, 1);
      expect(controller.progressPercent, ((1 / total) * 100).round());

      await controller.toggleTask(firstId);
      expect(controller.completedCount, 0);
      expect(controller.progressPercent, 0);
    });

    test('adds and deletes custom tasks and recalculates progress', () async {
      final controller = ChecklistController();
      final initialTotal = controller.totalCount;

      await controller.addCustomTask('Call bank hotline', category: 'Financial');
      expect(controller.totalCount, initialTotal + 1);
      expect(controller.customCount, 1);

      final customTask = controller.tasks.last;
      expect(customTask.isCustom, isTrue);
      expect(customTask.title, 'Call bank hotline');

      await controller.deleteTask(customTask.id);
      expect(controller.totalCount, initialTotal);
      expect(controller.customCount, 0);
    });
  });
}
