import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

class ScoreGaugeCard extends StatelessWidget {
  const ScoreGaugeCard({
    super.key,
    required this.score,
    required this.checklistCompleted,
    required this.checklistTotal,
    required this.exposedChecks,
    required this.onQuickCheck,
  });

  final int score;
  final int checklistCompleted;
  final int checklistTotal;
  final int exposedChecks;
  final VoidCallback onQuickCheck;

  Color _ringColor() {
    if (score >= 80) return AppColors.lightBlue;
    if (score >= 55) return const Color(0xFFFBBF24);
    return const Color(0xFFF87171);
  }

  String _scoreStatus() {
    if (score >= 80) return 'Strong Protection';
    if (score >= 55) return 'Needs Attention';
    return 'Action Required';
  }

  String _scoreHint() {
    if (score >= 80) {
      return 'Your security habits look solid. Keep monitoring new alerts.';
    }
    if (score >= 55) {
      return 'Complete a few checklist steps to boost your defense score.';
    }
    return 'Review exposed checks and enable stronger account protection.';
  }

  @override
  Widget build(BuildContext context) {
    final ringColor = _ringColor();

    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.heroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withAlpha(56),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Subtle decorative light-blue radial accents
            Positioned(
              right: -36,
              top: -42,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lightBlue.withAlpha(28),
                ),
              ),
            ),
            Positioned(
              left: -28,
              bottom: -54,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white.withAlpha(14),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 98,
                        height: 98,
                        child: CustomPaint(
                          painter: _ScoreRingPainter(
                            progress: (score / 100).clamp(0.0, 1.0),
                            arcColor: ringColor,
                            trackColor: AppColors.white.withAlpha(38),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$score',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    height: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'SCORE',
                                  style: TextStyle(
                                    color: AppColors.lightBlueSoft.withAlpha(210),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white.withAlpha(26),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: AppColors.lightBlue.withAlpha(90),
                                ),
                              ),
                              child: const Text(
                                'Security Readiness',
                                style: TextStyle(
                                  color: AppColors.lightBlueSoft,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _scoreStatus(),
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _scoreHint(),
                              style: TextStyle(
                                color: AppColors.white.withAlpha(210),
                                fontSize: 12.5,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _HeroPill(
                        icon: Icons.checklist_rounded,
                        label: '$checklistCompleted/$checklistTotal steps done',
                      ),
                      _HeroPill(
                        icon: exposedChecks == 0
                            ? Icons.verified_user_outlined
                            : Icons.gpp_maybe_outlined,
                        label: exposedChecks == 0
                            ? '0 exposed checks'
                            : '$exposedChecks exposed check${exposedChecks == 1 ? '' : 's'}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onQuickCheck,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.lightBlue,
                        foregroundColor: AppColors.navyDeep,
                        minimumSize: const Size.fromHeight(48),
                      ),
                      icon: const Icon(Icons.radar_rounded, size: 20),
                      label: const Text('Run Breach & Password Check'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({
    required this.icon,
    required this.label,
  });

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

class _ScoreRingPainter extends CustomPainter {
  _ScoreRingPainter({
    required this.progress,
    required this.arcColor,
    required this.trackColor,
  });

  final double progress;
  final Color arcColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 9.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final arcPaint = Paint()
      ..color = arcColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.arcColor != arcColor ||
        oldDelegate.trackColor != trackColor;
  }
}
