import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/quiz_models.dart';
import '../../data/services/quiz_bank_service.dart';
import '../../data/services/quiz_storage_service.dart';
import '../widgets/risk_badge.dart';
import '../widgets/section_header.dart';

enum _QuizPhase { intro, active, summary }

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizBankService _bank = QuizBankService();
  final QuizStorageService _storage = QuizStorageService();

  _QuizPhase _phase = _QuizPhase.intro;
  List<QuizQuestion> _sessionQuestions = [];
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  String _modeLabel = 'Quick 10';
  List<QuizResult> _savedResults = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final loaded = await _storage.loadResults();
    if (!mounted) return;
    setState(() => _savedResults = loaded);
  }

  void _startQuiz(int count, String modeLabel) {
    setState(() {
      _sessionQuestions = _bank.takeQuestions(count);
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _modeLabel = modeLabel;
      _phase = _QuizPhase.active;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = _sessionQuestions[_currentIndex];
    setState(() {
      _selectedOption = index;
      if (index == question.correctIndex) {
        _score++;
      }
    });
  }

  Future<void> _nextOrFinish() async {
    if (_currentIndex < _sessionQuestions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
      return;
    }

    final result = QuizResult(
      id: 'qr-${DateTime.now().microsecondsSinceEpoch}',
      score: _score,
      total: _sessionQuestions.length,
      completedAt: DateTime.now(),
      modeLabel: _modeLabel,
    );
    final updated = [result, ..._savedResults];
    setState(() {
      _savedResults = updated;
      _phase = _QuizPhase.summary;
    });
    await _storage.saveResults(updated);
  }

  Future<void> _clearHistory() async {
    setState(() => _savedResults = []);
    await _storage.saveResults(const []);
  }

  int get _bestPercent {
    if (_savedResults.isEmpty) return 0;
    return _savedResults
        .map((r) => r.percentage)
        .reduce((a, b) => a > b ? a : b);
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cybersecurity Quiz'),
        actions: [
          if (_phase == _QuizPhase.active)
            TextButton(
              onPressed: () => setState(() => _phase = _QuizPhase.intro),
              child: const Text(
                'Exit',
                style: TextStyle(color: AppColors.lightBlueSoft),
              ),
            ),
        ],
      ),
      body: ResponsiveContainer(
        child: switch (_phase) {
          _QuizPhase.intro => _buildIntro(context, padding),
          _QuizPhase.active => _buildActive(context, padding),
          _QuizPhase.summary => _buildSummary(context, padding),
        },
      ),
    );
  }

  Widget _buildIntro(BuildContext context, EdgeInsets padding) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final totalBank = _bank.allQuestions.length;

    return ListView(
      padding: padding,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppTheme.heroGradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withAlpha(48),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.white.withAlpha(24),
                  borderRadius: BorderRadius.circular(999),
                  border:
                      Border.all(color: AppColors.lightBlue.withAlpha(95)),
                ),
                child: Text(
                  '$totalBank-QUESTION BANK',
                  style: const TextStyle(
                    color: AppColors.lightBlueSoft,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Test your cyber safety knowledge',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Multiple-choice questions with instant explanations and locally saved score history.',
                style: TextStyle(
                  color: AppColors.white.withAlpha(215),
                  fontSize: 13.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _StatChip(
                    icon: Icons.emoji_events_outlined,
                    label: 'Best: $_bestPercent%',
                  ),
                  _StatChip(
                    icon: Icons.history_rounded,
                    label: '${_savedResults.length} attempt${_savedResults.length == 1 ? '' : 's'}',
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionHeader(
          title: 'Choose Quiz Length',
          subtitle: 'Pick a quick warm-up or the full 50-question challenge',
        ),
        const SizedBox(height: 10),
        _ModeCard(
          title: 'Quick 10',
          subtitle: '10 questions · ~3 min warm-up',
          icon: Icons.bolt_rounded,
          isLight: isLight,
          onTap: () => _startQuiz(10, 'Quick 10'),
        ),
        const SizedBox(height: 10),
        _ModeCard(
          title: 'Standard 20',
          subtitle: '20 questions · ~6 min practice',
          icon: Icons.school_outlined,
          isLight: isLight,
          onTap: () => _startQuiz(20, 'Standard 20'),
        ),
        const SizedBox(height: 10),
        _ModeCard(
          title: 'Full 50 Challenge',
          subtitle: 'All 50 questions · Complete mastery test',
          icon: Icons.workspace_premium_outlined,
          isLight: isLight,
          onTap: () => _startQuiz(50, 'Full 50'),
        ),
        const SizedBox(height: 22),
        SectionHeader(
          title: 'Saved Results',
          subtitle: 'Stored locally on your device',
          actionLabel: _savedResults.isEmpty ? null : 'Clear',
          onAction: _savedResults.isEmpty ? null : _clearHistory,
        ),
        const SizedBox(height: 10),
        if (_savedResults.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(
                    Icons.assessment_outlined,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No saved results yet. Complete a quiz to track your scores here.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          for (final res in _savedResults) ...[
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isLight
                      ? AppColors.lightBlueSoft
                      : AppColors.darkSurfaceElevated,
                  child: Text(
                    '${res.percentage}%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: isLight ? AppColors.navy : AppColors.lightBlue,
                    ),
                  ),
                ),
                title: Text(
                  '${res.modeLabel} · ${res.score}/${res.total}',
                  style: theme.textTheme.titleSmall,
                ),
                subtitle: Text(
                  DateFormatter.dateTime(res.completedAt),
                  style: theme.textTheme.bodySmall,
                ),
                trailing: RiskBadge(
                  label: res.grade,
                  color: res.percentage >= 75
                      ? AppColors.riskSafe
                      : res.percentage >= 50
                          ? AppColors.riskMedium
                          : AppColors.riskHigh,
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }

  Widget _buildActive(BuildContext context, EdgeInsets padding) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final question = _sessionQuestions[_currentIndex];
    final total = _sessionQuestions.length;
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;
    final progress = (_currentIndex + (answered ? 1 : 0)) / total;

    return ListView(
      padding: padding,
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of $total',
              style: theme.textTheme.titleSmall,
            ),
            const Spacer(),
            RiskBadge(
              label: 'Score: $_score',
              color: isLight ? AppColors.navy : AppColors.lightBlue,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            color: isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: isLight
                        ? AppColors.lightBlueSoft
                        : AppColors.darkSurfaceElevated,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    question.category,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: isLight
                          ? AppColors.lightBlueDeep
                          : AppColors.lightBlue,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(question.question, style: theme.textTheme.titleMedium),
                const SizedBox(height: 16),
                for (var i = 0; i < question.options.length; i++) ...[
                  _QuizOptionTile(
                    text: question.options[i],
                    isSelected: _selectedOption == i,
                    isCorrect: i == question.correctIndex,
                    revealResult: answered,
                    isLight: isLight,
                    onTap: () => _selectOption(i),
                  ),
                  if (i < question.options.length - 1)
                    const SizedBox(height: 10),
                ],
                if (answered) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color:
                          (isCorrect ? AppColors.riskSafe : AppColors.riskHigh)
                              .withAlpha(22),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: (isCorrect
                                ? AppColors.riskSafe
                                : AppColors.riskHigh)
                            .withAlpha(90),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCorrect ? 'Correct!' : 'Not quite right',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: isCorrect
                                ? AppColors.riskSafe
                                : AppColors.riskHigh,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          question.explanation,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: answered ? _nextOrFinish : null,
            icon: Icon(
              _currentIndex < total - 1
                  ? Icons.arrow_forward_rounded
                  : Icons.flag_rounded,
            ),
            label: Text(
              _currentIndex < total - 1 ? 'Next Question' : 'Finish & Save Score',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummary(BuildContext context, EdgeInsets padding) {
    final total = _sessionQuestions.length;
    final pct = total == 0 ? 0 : ((_score / total) * 100).round();
    final accent = pct >= 75
        ? AppColors.riskSafe
        : pct >= 50
            ? AppColors.riskMedium
            : AppColors.riskHigh;

    return ListView(
      padding: padding,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: accent.withAlpha(26),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.emoji_events_outlined,
                    size: 36,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Quiz Complete!',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                Text(
                  '$_score / $total ($pct%)',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Result saved locally in your history.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => setState(() => _phase = _QuizPhase.intro),
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Back to Quiz Menu'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white.withAlpha(22),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.lightBlue),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isLight,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isLight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isLight
                ? AppColors.lightBlueSoft
                : AppColors.navySoft.withAlpha(150),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: isLight ? AppColors.navy : AppColors.lightBlue,
          ),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleSmall),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(Icons.arrow_forward_rounded),
      ),
    );
  }
}

class _QuizOptionTile extends StatelessWidget {
  const _QuizOptionTile({
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.revealResult,
    required this.isLight,
    required this.onTap,
  });

  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool revealResult;
  final bool isLight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = isLight ? AppColors.borderLight : AppColors.darkBorder;
    Color bgColor = isLight ? AppColors.iceBackground : AppColors.darkBackground;
    IconData icon = Icons.radio_button_off_rounded;
    Color iconColor = Theme.of(context).colorScheme.onSurfaceVariant;

    if (revealResult) {
      if (isCorrect) {
        borderColor = AppColors.riskSafe;
        bgColor = AppColors.riskSafe.withAlpha(20);
        icon = Icons.check_circle_rounded;
        iconColor = AppColors.riskSafe;
      } else if (isSelected) {
        borderColor = AppColors.riskHigh;
        bgColor = AppColors.riskHigh.withAlpha(20);
        icon = Icons.cancel_rounded;
        iconColor = AppColors.riskHigh;
      }
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: isSelected ? 1.6 : 1),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: iconColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
      ),
    );
  }
}
