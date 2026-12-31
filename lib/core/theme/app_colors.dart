import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand Palette: Navy Blue, White & Light Blue
  static const Color navyDeep = Color(0xFF061629);
  static const Color navy = Color(0xFF0A2540);
  static const Color navyMedium = Color(0xFF123760);
  static const Color navySoft = Color(0xFF1E4E80);

  static const Color lightBlue = Color(0xFF38BDF8);
  static const Color lightBlueDeep = Color(0xFF0284C7);
  static const Color lightBlueSoft = Color(0xFFE0F2FE);
  static const Color lightBlueBorder = Color(0xFFBAE6FD);

  static const Color white = Color(0xFFFFFFFF);
  static const Color iceBackground = Color(0xFFF3F8FD);
  static const Color iceSurface = Color(0xFFEAF2FA);
  static const Color borderLight = Color(0xFFD6E4F0);

  // Dark Mode Navy Surfaces
  static const Color darkBackground = Color(0xFF061322);
  static const Color darkSurface = Color(0xFF0D2138);
  static const Color darkSurfaceElevated = Color(0xFF142E4C);
  static const Color darkBorder = Color(0xFF1F426B);

  // Text Neutrals
  static const Color textPrimaryLight = Color(0xFF0A2540);
  static const Color textSecondaryLight = Color(0xFF4A627A);
  static const Color textPrimaryDark = Color(0xFFF1F7FC);
  static const Color textSecondaryDark = Color(0xFFA3BBD4);

  // Semantic Risk Colors
  static const Color riskSafe = Color(0xFF059669);
  static const Color riskLow = Color(0xFF0284C7);
  static const Color riskMedium = Color(0xFFD97706);
  static const Color riskHigh = Color(0xFFDC2626);
  static const Color riskCritical = Color(0xFF9F1239);
}
