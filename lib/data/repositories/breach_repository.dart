import '../models/breach_record.dart';
import '../models/password_analysis.dart';
import '../models/security_tip.dart';
import '../services/local_breach_service.dart';
import '../services/password_analyzer_service.dart';

class BreachRepository {
  BreachRepository({
    LocalBreachService? breachService,
    PasswordAnalyzerService? passwordAnalyzer,
  })  : _breachService = breachService ?? LocalBreachService(),
        _passwordAnalyzer = passwordAnalyzer ?? PasswordAnalyzerService();

  final LocalBreachService _breachService;
  final PasswordAnalyzerService _passwordAnalyzer;

  List<BreachRecord> getRecentBreaches() => _breachService.recentBreaches;

  List<SecurityTip> getSecurityTips() => _breachService.tips;

  List<BreachRecord> checkTarget(String target) =>
      _breachService.checkTarget(target);

  PasswordAnalysis analyzePassword(String password) =>
      _passwordAnalyzer.analyze(password);
}
