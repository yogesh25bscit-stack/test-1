import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.navy,
      AppColors.navyMedium,
      AppColors.navySoft,
    ],
  );

  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.navy,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.lightBlueSoft,
      onPrimaryContainer: AppColors.navy,
      secondary: AppColors.lightBlueDeep,
      onSecondary: AppColors.white,
      secondaryContainer: Color(0xFFDCF0FF),
      onSecondaryContainer: AppColors.navy,
      tertiary: AppColors.lightBlue,
      onTertiary: AppColors.navyDeep,
      error: AppColors.riskHigh,
      onError: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.textPrimaryLight,
      onSurfaceVariant: AppColors.textSecondaryLight,
      surfaceContainerHighest: AppColors.iceSurface,
      outline: AppColors.lightBlueBorder,
      outlineVariant: AppColors.borderLight,
      shadow: Color(0x1A0A2540),
      scrim: Color(0x66061629),
      inverseSurface: AppColors.navy,
      onInverseSurface: AppColors.white,
      inversePrimary: AppColors.lightBlue,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackground: AppColors.iceBackground,
      cardBorderColor: AppColors.borderLight,
      navBackground: AppColors.white,
      navIndicator: AppColors.lightBlueSoft,
      navSelectedIcon: AppColors.navy,
      navUnselectedIcon: AppColors.textSecondaryLight,
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.lightBlue,
      onPrimary: AppColors.navyDeep,
      primaryContainer: AppColors.darkSurfaceElevated,
      onPrimaryContainer: AppColors.lightBlueSoft,
      secondary: Color(0xFF7DD3FC),
      onSecondary: AppColors.navyDeep,
      secondaryContainer: AppColors.navyMedium,
      onSecondaryContainer: AppColors.white,
      tertiary: Color(0xFF93C5FD),
      onTertiary: AppColors.navyDeep,
      error: Color(0xFFF87171),
      onError: AppColors.navyDeep,
      surface: AppColors.darkSurface,
      onSurface: AppColors.textPrimaryDark,
      onSurfaceVariant: AppColors.textSecondaryDark,
      surfaceContainerHighest: AppColors.darkSurfaceElevated,
      outline: AppColors.darkBorder,
      outlineVariant: AppColors.darkBorder,
      shadow: Color(0x66000000),
      scrim: Color(0x99020912),
      inverseSurface: AppColors.white,
      onInverseSurface: AppColors.navy,
      inversePrimary: AppColors.navy,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackground: AppColors.darkBackground,
      cardBorderColor: AppColors.darkBorder,
      navBackground: AppColors.darkSurface,
      navIndicator: AppColors.navySoft,
      navSelectedIcon: AppColors.lightBlue,
      navUnselectedIcon: AppColors.textSecondaryDark,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required Color cardBorderColor,
    required Color navBackground,
    required Color navIndicator,
    required Color navSelectedIcon,
    required Color navUnselectedIcon,
  }) {
    final isLight = colorScheme.brightness == Brightness.light;
    final textColor = colorScheme.onSurface;
    final secondaryText = colorScheme.onSurfaceVariant;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
          color: textColor,
        ),
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3,
          color: textColor,
        ),
        titleLarge: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: textColor,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
        titleSmall: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          height: 1.45,
          color: textColor,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: textColor,
        ),
        bodySmall: TextStyle(
          fontSize: 12.5,
          height: 1.4,
          color: secondaryText,
        ),
        labelLarge: TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: secondaryText,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: secondaryText,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: isLight ? AppColors.navy : AppColors.darkBackground,
        foregroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
          color: AppColors.white,
        ),
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: cardBorderColor),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          side: BorderSide(color: colorScheme.secondary.withAlpha(140)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cardBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cardBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: isLight ? AppColors.lightBlueDeep : AppColors.lightBlue,
            width: 1.8,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.riskHigh),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.primaryContainer,
        side: BorderSide(color: cardBorderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        labelStyle: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 0,
        backgroundColor: navBackground,
        indicatorColor: navIndicator,
        surfaceTintColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? navSelectedIcon : navUnselectedIcon,
            size: 24,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? navSelectedIcon : navUnselectedIcon,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: isLight ? AppColors.navy : AppColors.darkSurface,
        indicatorColor: AppColors.lightBlue.withAlpha(56),
        selectedIconTheme: const IconThemeData(color: AppColors.lightBlue),
        unselectedIconTheme: IconThemeData(color: AppColors.white.withAlpha(185)),
        selectedLabelTextStyle: const TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        unselectedLabelTextStyle: TextStyle(
          color: AppColors.white.withAlpha(175),
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.navy,
        contentTextStyle: const TextStyle(color: AppColors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: cardBorderColor,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
