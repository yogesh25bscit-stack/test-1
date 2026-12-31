import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/quiz_models.dart';

/// Persists cybersecurity quiz results locally using SharedPreferences.
class QuizStorageService {
  static const String _storageKey = 'breachly_quiz_results_v1';

  Future<List<QuizResult>> loadResults() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null || raw.isEmpty) return [];
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => QuizResult.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveResults(List<QuizResult> results) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(results.map((r) => r.toJson()).toList());
      await prefs.setString(_storageKey, encoded);
    } catch (_) {
      // Ignore storage errors gracefully (e.g., restricted test sandboxes).
    }
  }
}
