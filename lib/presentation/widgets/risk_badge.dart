import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/breach_record.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  factory RiskBadge.fromSeverity(BreachSeverity severity) {
    switch (severity) {
      case BreachSeverity.low:
        return RiskBadge(
          label: severity.label,
          color: AppColors.riskLow,
          icon: Icons.info_outline,
        );
      case BreachSeverity.medium:
        return RiskBadge(
          label: severity.label,
          color: AppColors.riskMedium,
          icon: Icons.warning_amber_rounded,
        );
      case BreachSeverity.high:
        return RiskBadge(
          label: severity.label,
          color: AppColors.riskHigh,
          icon: Icons.gpp_maybe_outlined,
        );
      case BreachSeverity.critical:
        return RiskBadge(
          label: severity.label,
          color: AppColors.riskCritical,
          icon: Icons.dangerous_outlined,
        );
    }
  }

  factory RiskBadge.safe({String label = 'No Match'}) {
    return RiskBadge(
      label: label,
      color: AppColors.riskSafe,
      icon: Icons.verified_user_outlined,
    );
  }

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(32),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(90)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
