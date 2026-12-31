import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/checklist_task.dart';

/// Persists response checklist tasks and completion state locally on device.
class ChecklistStorageService {
  static const String _storageKey = 'breachly_response_checklist_v1';

  static const List<ChecklistTask> defaultTasks = [
    ChecklistTask(
      id: 'chk-1',
      title: 'Change password on the affected account',
      category: 'Passwords',
    ),
    ChecklistTask(
      id: 'chk-2',
      title: 'Update any other account using the same password',
      category: 'Passwords',
    ),
    ChecklistTask(
      id: 'chk-3',
      title: 'Enable app-based 2FA or passkeys on email & banking',
      category: 'Security',
    ),
    ChecklistTask(
      id: 'chk-4',
      title: 'Sign out of all active devices and sessions',
      category: 'Access',
    ),
    ChecklistTask(
      id: 'chk-5',
      title: 'Review recent bank and card transactions for fraud',
      category: 'Financial',
    ),
    ChecklistTask(
      id: 'chk-6',
      title: 'Save screenshots or notices from the breach',
      category: 'Evidence',
    ),
    ChecklistTask(
      id: 'chk-7',
      title: 'Report cyber fraud at cybercrime.gov.in or dial 1930',
      category: 'Reporting',
    ),
    ChecklistTask(
      id: 'chk-8',
      title: 'Revoke suspicious third-party apps & extensions',
      category: 'Privacy',
    ),
  ];

  Future<List<ChecklistTask>> loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null || raw.isEmpty) {
        return List<ChecklistTask>.from(defaultTasks);
      }
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => ChecklistTask.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return List<ChecklistTask>.from(defaultTasks);
    }
  }

  Future<void> saveTasks(List<ChecklistTask> tasks) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
      await prefs.setString(_storageKey, encoded);
    } catch (_) {
      // Ignore storage errors gracefully (e.g., restricted test sandboxes).
    }
  }
}
