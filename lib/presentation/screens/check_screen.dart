import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/validators.dart';
import '../../data/models/check_history_item.dart';
import '../../data/models/password_analysis.dart';
import '../controllers/breachly_controller.dart';
import '../widgets/breach_card.dart';
import '../widgets/risk_badge.dart';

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
        return AppColors.lightBlueDeep;
      case PasswordStrength.veryStrong:
        return AppColors.riskSafe;
    }
  }

  int _strengthBars(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 1;
      case PasswordStrength.fair:
        return 2;
      case PasswordStrength.strong:
        return 3;
      case PasswordStrength.veryStrong:
        return 4;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = Responsive.isWide(context);
    final padding = Responsive.pagePadding(context);
    final lastResult = widget.controller.lastResult;
    final analysis = widget.controller.lastPasswordAnalysis;

    final lookupCard = _buildLookupCard(context, theme, lastResult);
    final passwordCard = _buildPasswordCard(context, theme, analysis);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Security Check'),
      ),
      body: ResponsiveContainer(
        child: ListView(
          padding: padding,
          children: [
            const _IntroHeader(
              icon: Icons.radar_rounded,
              title: 'Check exposure in seconds',
              subtitle:
                  'Look up an email or domain and test password strength privately on your device.',
            ),
            const SizedBox(height: 16),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: lookupCard),
                  const SizedBox(width: 16),
                  Expanded(child: passwordCard),
                ],
              )
            else ...[
              lookupCard,
              const SizedBox(height: 18),
              passwordCard,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLookupCard(
    BuildContext context,
    ThemeData theme,
    CheckHistoryItem? lastResult,
  ) {
    final isLight = theme.brightness == Brightness.light;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CardTitleRow(
                    icon: Icons.alternate_email_rounded,
                    title: 'Email or Domain Lookup',
                    subtitle: 'Search the local sample breach catalog',
                    isLight: isLight,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _targetController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.search,
                    autocorrect: false,
                    validator: Validators.validateTarget,
                    onFieldSubmitted: (_) => _runCheck(),
                    decoration: const InputDecoration(
                      labelText: 'Email address or domain',
                      hintText: 'alex.demo@example.com',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.bolt_rounded, size: 16),
                        label: const Text('Try exposed demo'),
                        onPressed: () => _fillDemo('alex.demo@example.com'),
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.verified_outlined, size: 16),
                        label: const Text('Try clean demo'),
                        onPressed: () => _fillDemo('clean.user@example.org'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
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
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: lastResult == null
              ? const SizedBox.shrink()
              : Padding(
                  key: ValueKey(lastResult.id),
                  padding: const EdgeInsets.only(top: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ResultBanner(result: lastResult),
                      if (lastResult.matchedBreaches.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        for (final breach in lastResult.matchedBreaches) ...[
                          BreachCard(breach: breach),
                          const SizedBox(height: 10),
                        ],
                      ],
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildPasswordCard(
    BuildContext context,
    ThemeData theme,
    PasswordAnalysis? analysis,
  ) {
    final isLight = theme.brightness == Brightness.light;
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CardTitleRow(
              icon: Icons.password_rounded,
              title: 'Password Strength Checker',
              subtitle: 'Analyzed in memory — never saved or sent',
              isLight: isLight,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              autocorrect: false,
              enableSuggestions: false,
              onChanged: widget.controller.evaluatePassword,
              decoration: InputDecoration(
                labelText: 'Sample password',
                hintText: 'Type a password to evaluate',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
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
                    icon: Icons.speed_rounded,
                  ),
                  const Spacer(),
                  Text(
                    '${analysis.entropyBits.toStringAsFixed(0)} bits · ${analysis.estimatedCrackTime}',
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: List.generate(4, (index) {
                  final active = index < _strengthBars(analysis.strength);
                  return Expanded(
                    child: Container(
                      height: 8,
                      margin: EdgeInsets.only(right: index < 3 ? 6 : 0),
                      decoration: BoxDecoration(
                        color: active
                            ? _strengthColor(analysis.strength)
                            : colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _CriteriaPill(
                    label: '12+ chars',
                    met: analysis.hasMinLength,
                  ),
                  _CriteriaPill(
                    label: 'Uppercase',
                    met: analysis.hasUppercase,
                  ),
                  _CriteriaPill(
                    label: 'Lowercase',
                    met: analysis.hasLowercase,
                  ),
                  _CriteriaPill(
                    label: 'Number',
                    met: analysis.hasDigit,
                  ),
                  _CriteriaPill(
                    label: 'Symbol',
                    met: analysis.hasSymbol,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Suggestions',
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 6),
                    for (final tip in analysis.suggestions)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 15,
                              color: colorScheme.secondary,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                tip,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _IntroHeader extends StatelessWidget {
  const _IntroHeader({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isLight
                ? AppColors.lightBlueSoft
                : AppColors.navySoft.withAlpha(160),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: isLight ? AppColors.navy : AppColors.lightBlue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(subtitle, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _CardTitleRow extends StatelessWidget {
  const _CardTitleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isLight,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isLight
                ? AppColors.navy
                : AppColors.lightBlue.withAlpha(38),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            icon,
            color: isLight ? AppColors.white : AppColors.lightBlue,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall),
              Text(subtitle, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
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
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withAlpha(24),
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
            size: 26,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.isExposed
                      ? '$count breach match${count == 1 ? '' : 'es'} found'
                      : 'Good news — no breach matches found',
                  style: theme.textTheme.titleSmall?.copyWith(color: color),
                ),
                const SizedBox(height: 2),
                Text(
                  result.target,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withAlpha(24),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(met ? 90 : 40)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            met ? Icons.check_circle_rounded : Icons.circle_outlined,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 5),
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
