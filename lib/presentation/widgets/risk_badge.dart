import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/breach_record.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.onDark = false,
  });

  factory RiskBadge.fromSeverity(BreachSeverity severity) {
    switch (severity) {
      case BreachSeverity.low:
        return RiskBadge(
          label: severity.label,
          color: AppColors.riskLow,
          icon: Icons.info_outline_rounded,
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

  factory RiskBadge.safe({String label = 'Clean'}) {
    return RiskBadge(
      label: label,
      color: AppColors.riskSafe,
      icon: Icons.verified_user_outlined,
    );
  }

  final String label;
  final Color color;
  final IconData? icon;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final bgColor = onDark ? color.withAlpha(54) : color.withAlpha(24);
    final borderColor = onDark ? color.withAlpha(140) : color.withAlpha(80);
    final fgColor = onDark ? AppColors.white : color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13.5, color: onDark ? color : fgColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: fgColor,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
