import 'package:flutter/material.dart';

import '../../core/utils/validators.dart';
import '../../data/models/breach_record.dart';
import '../../data/models/check_history_item.dart';
import '../../data/models/password_analysis.dart';
import '../../data/models/risk_assessment.dart';
import '../../data/models/security_tip.dart';
import '../../data/repositories/breach_repository.dart';

class BreachlyController extends ChangeNotifier {
  BreachlyController({BreachRepository? repository})
      : _repository = repository ?? BreachRepository() {
    _recentBreaches = _repository.getRecentBreaches();
    _tips = _repository.getSecurityTips();
    _history = [
      CheckHistoryItem(
        id: 'seed-1',
        target: 'alex.demo@example.com',
        checkedAt: DateTime(2026, 12, 28, 14, 15),
        matchedBreaches: _repository.checkTarget('alex.demo@example.com'),
        isEmail: true,
      ),
      CheckHistoryItem(
        id: 'seed-2',
        target: 'safe.user@example.org',
        checkedAt: DateTime(2026, 12, 29, 9, 40),
        matchedBreaches: const [],
        isEmail: true,
      ),
    ];
    _completedChecklistIds.add('tip-updates');
  }

  final BreachRepository _repository;

  ThemeMode _themeMode = ThemeMode.system;
  int _selectedTab = 0;
  bool _hasSeenOnboarding = false;
  late final List<BreachRecord> _recentBreaches;
  late final List<SecurityTip> _tips;
  late List<CheckHistoryItem> _history;
  final Set<String> _completedChecklistIds = {};
  CheckHistoryItem? _lastResult;
  PasswordAnalysis? _lastPasswordAnalysis;
  RiskEvaluation? _lastRiskEvaluation;
  int _nextId = 1;

  ThemeMode get themeMode => _themeMode;
  int get selectedTab => _selectedTab;
  bool get hasSeenOnboarding => _hasSeenOnboarding;
  List<BreachRecord> get recentBreaches => List.unmodifiable(_recentBreaches);
  List<SecurityTip> get tips => List.unmodifiable(_tips);
  List<CheckHistoryItem> get history => List.unmodifiable(_history);
  Set<String> get completedChecklistIds =>
      Set.unmodifiable(_completedChecklistIds);
  CheckHistoryItem? get lastResult => _lastResult;
  PasswordAnalysis? get lastPasswordAnalysis => _lastPasswordAnalysis;
  RiskEvaluation? get lastRiskEvaluation => _lastRiskEvaluation;

  int get checklistTotal =>
      _tips.where((tip) => tip.isChecklistItem).length;

  int get checklistCompleted => _tips
      .where(
        (tip) => tip.isChecklistItem && _completedChecklistIds.contains(tip.id),
      )
      .length;

  int get exposedChecksCount =>
      _history.where((item) => item.isExposed).length;

  /// Dynamic readiness score (0..100) weighted by hygiene checklist & exposure ratio.
  int get securityScore {
    final hygieneRatio =
        checklistTotal == 0 ? 1.0 : checklistCompleted / checklistTotal;
    final hygienePoints = (hygieneRatio * 65).round();
    final exposurePenalty = (exposedChecksCount * 8).clamp(0, 35);
    return (35 + hygienePoints - exposurePenalty).clamp(0, 100);
  }

  void setTab(int index) {
    if (_selectedTab == index) return;
    _selectedTab = index;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void completeOnboarding() {
    if (_hasSeenOnboarding) return;
    _hasSeenOnboarding = true;
    notifyListeners();
  }

  void resetOnboarding() {
    _hasSeenOnboarding = false;
    notifyListeners();
  }

  void setLastRiskEvaluation(RiskEvaluation evaluation) {
    _lastRiskEvaluation = evaluation;
    notifyListeners();
  }

  CheckHistoryItem runBreachCheck(String rawTarget) {
    final normalized = rawTarget.trim().toLowerCase();
    final matches = _repository.checkTarget(normalized);
    final item = CheckHistoryItem(
      id: 'chk-${_nextId++}',
      target: normalized,
      checkedAt: DateTime.now(),
      matchedBreaches: matches,
      isEmail: Validators.isValidEmail(normalized),
    );
    _lastResult = item;
    _history = [item, ..._history];
    notifyListeners();
    return item;
  }

  /// Runs a breach check and switches straight to the Check tab.
  CheckHistoryItem runCheckAndNavigate(String rawTarget) {
    final item = runBreachCheck(rawTarget);
    _selectedTab = 1;
    notifyListeners();
    return item;
  }

  void clearLastResult() {
    _lastResult = null;
    notifyListeners();
  }

  PasswordAnalysis evaluatePassword(String password) {
    final analysis = _repository.analyzePassword(password);
    _lastPasswordAnalysis = analysis;
    notifyListeners();
    return analysis;
  }

  void toggleChecklistItem(String tipId) {
    if (!_completedChecklistIds.add(tipId)) {
      _completedChecklistIds.remove(tipId);
    }
    notifyListeners();
  }

  void deleteHistoryItem(String id) {
    _history = _history.where((item) => item.id != id).toList();
    if (_lastResult?.id == id) {
      _lastResult = null;
    }
    notifyListeners();
  }

  void clearHistory() {
    _history = [];
    _lastResult = null;
    notifyListeners();
  }

  void resetDemoData() {
    _completedChecklistIds
      ..clear()
      ..add('tip-updates');
    _lastPasswordAnalysis = null;
    _lastResult = null;
    _history = [
      CheckHistoryItem(
        id: 'seed-reset-1',
        target: 'alex.demo@example.com',
        checkedAt: DateTime.now(),
        matchedBreaches: _repository.checkTarget('alex.demo@example.com'),
        isEmail: true,
      ),
    ];
    notifyListeners();
  }
}
