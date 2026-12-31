import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../data/models/check_history_item.dart';
import '../../data/models/password_analysis.dart';
import '../controllers/breachly_controller.dart';
import '../widgets/breach_card.dart';
import '../widgets/risk_badge.dart';
import '../widgets/section_header.dart';

class CheckScreen extends StatefulWidget {
  const CheckScreen({
    super.key,
    required this.controller,
  });

  final BreachlyController controller;

  @override
  State<CheckScreen> createState() => _CheckScreenState();
}

class _CheckScreenState extends State<CheckScreen> {
  final _formKey = GlobalKey<FormState>();
  final _targetController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _targetController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _runCheck() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    widget.controller.runBreachCheck(_targetController.text);
  }

  void _fillDemo(String value) {
    _targetController.text = value;
    widget.controller.runBreachCheck(value);
  }

  Color _strengthColor(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return AppColors.riskHigh;
      case PasswordStrength.fair:
        return AppColors.riskMedium;
      case PasswordStrength.strong:
        return AppColors.riskLow;
      case PasswordStrength.veryStrong:
        return AppColors.riskSafe;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final lastResult = widget.controller.lastResult;
    final analysis = widget.controller.lastPasswordAnalysis;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Security Check',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          const SectionHeader(title: 'Email or Domain Lookup'),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Check an email or domain against the local sample breach catalog.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _targetController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.search,
                      autocorrect: false,
                      validator: Validators.validateTarget,
                      onFieldSubmitted: (_) => _runCheck(),
                      decoration: const InputDecoration(
                        hintText: 'alex.demo@example.com or domain',
                        prefixIcon: Icon(Icons.search_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        ActionChip(
                          label: const Text('Try exposed demo'),
                          onPressed: () => _fillDemo('alex.demo@example.com'),
                        ),
                        ActionChip(
                          label: const Text('Try clean demo'),
                          onPressed: () => _fillDemo('clean.user@example.org'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _runCheck,
                        icon: const Icon(Icons.shield_outlined),
                        label: const Text('Check Exposure'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (lastResult != null) ...[
            const SizedBox(height: 16),
            _ResultBanner(result: lastResult),
            if (lastResult.matchedBreaches.isNotEmpty) ...[
              const SizedBox(height: 12),
              for (final breach in lastResult.matchedBreaches) ...[
                BreachCard(breach: breach),
                const SizedBox(height: 10),
              ],
            ],
          ],
          const SizedBox(height: 24),
          const SectionHeader(title: 'On-Device Password Analyzer'),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Passwords are analyzed strictly in memory and are never saved or sent anywhere.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    autocorrect: false,
                    enableSuggestions: false,
                    onChanged: widget.controller.evaluatePassword,
                    decoration: InputDecoration(
                      hintText: 'Type a sample password to test',
                      prefixIcon: const Icon(Icons.password_rounded),
                      suffixIcon: IconButton(
                        tooltip: _obscurePassword ? 'Show' : 'Hide',
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                  ),
                  if (analysis != null) ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        RiskBadge(
                          label: analysis.strength.label,
                          color: _strengthColor(analysis.strength),
                          icon: Icons.bolt_rounded,
                        ),
                        const Spacer(),
                        Text(
                          '${analysis.entropyBits.toStringAsFixed(0)} bits · ${analysis.estimatedCrackTime}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: analysis.score,
                        minHeight: 8,
                        color: _strengthColor(analysis.strength),
                        backgroundColor: colorScheme.surfaceContainerHighest,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _CriteriaPill(
                          label: '12+ chars',
                          met: analysis.hasMinLength,
                        ),
                        _CriteriaPill(
                          label: 'A–Z',
                          met: analysis.hasUppercase,
                        ),
                        _CriteriaPill(
                          label: 'a–z',
                          met: analysis.hasLowercase,
                        ),
                        _CriteriaPill(
                          label: '0–9',
                          met: analysis.hasDigit,
                        ),
                        _CriteriaPill(
                          label: 'Symbol',
                          met: analysis.hasSymbol,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    for (final tip in analysis.suggestions)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.arrow_right_rounded,
                              size: 18,
                              color: colorScheme.primary,
                            ),
                            Expanded(
                              child: Text(
                                tip,
                                style: theme.textTheme.bodySmall,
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
        ],
      ),
    );
  }
}

class _ResultBanner extends StatelessWidget {
  const _ResultBanner({required this.result});

  final CheckHistoryItem result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = result.isExposed ? AppColors.riskHigh : AppColors.riskSafe;
    final count = result.matchedBreaches.length;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withAlpha(90)),
      ),
      child: Row(
        children: [
          Icon(
            result.isExposed
                ? Icons.gpp_maybe_outlined
                : Icons.verified_user_outlined,
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.isExposed
                      ? '$count breach match${count == 1 ? '' : 'es'} found'
                      : 'No breach matches found',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  result.target,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CriteriaPill extends StatelessWidget {
  const _CriteriaPill({
    required this.label,
    required this.met,
  });

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final color = met ? AppColors.riskSafe : Theme.of(context).hintColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            met ? Icons.check_circle_outline : Icons.circle_outlined,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
