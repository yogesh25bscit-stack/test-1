import 'package:flutter/foundation.dart';

import '../../data/models/checklist_task.dart';
import '../../data/services/checklist_storage_service.dart';

class ChecklistController extends ChangeNotifier {
  ChecklistController({ChecklistStorageService? storageService})
      : _storage = storageService ?? ChecklistStorageService() {
    _tasks = List<ChecklistTask>.from(ChecklistStorageService.defaultTasks);
  }

  final ChecklistStorageService _storage;
  late List<ChecklistTask> _tasks;
  bool _isLoaded = false;
  int _customCounter = 1;

  List<ChecklistTask> get tasks => List.unmodifiable(_tasks);
  bool get isLoaded => _isLoaded;

  int get totalCount => _tasks.length;
  int get completedCount => _tasks.where((t) => t.isCompleted).length;
  int get pendingCount => totalCount - completedCount;
  int get customCount => _tasks.where((t) => t.isCustom).length;

  double get progress => totalCount == 0 ? 0.0 : completedCount / totalCount;
  int get progressPercent => (progress * 100).round();

  Future<void> load() async {
    _tasks = await _storage.loadTasks();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggleTask(String id) async {
    _tasks = [
      for (final task in _tasks)
        if (task.id == id)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }

  Future<void> addCustomTask(String rawTitle, {String category = 'Custom'}) async {
    final title = rawTitle.trim();
    if (title.isEmpty) return;
    final task = ChecklistTask(
      id: 'custom-${DateTime.now().microsecondsSinceEpoch}-${_customCounter++}',
      title: title,
      category: category,
      isCompleted: false,
      isCustom: true,
    );
    _tasks = [..._tasks, task];
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }

  Future<void> deleteTask(String id) async {
    _tasks = _tasks.where((task) => task.id != id).toList();
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }

  Future<void> resetToDefaults() async {
    _tasks = List<ChecklistTask>.from(ChecklistStorageService.defaultTasks);
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }
}
