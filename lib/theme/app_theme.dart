import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF006d2f);
  static const primaryContainer = Color(0xFF25d366);
  static const onPrimaryContainer = Color(0xFF005523);
  static const onPrimary = Color(0xFFffffff);
  
  static const secondary = Color(0xFF5f5e5e);
  static const secondaryContainer = Color(0xFFe2dfde);
  static const onSecondaryContainer = Color(0xFF636262);
  static const onSecondary = Color(0xFFffffff);
  
  static const surface = Color(0xFFf8f9fa);
  static const onSurface = Color(0xFF191c1d);
  static const onSurfaceVariant = Color(0xFF3c4a3d);
  static const surfaceVariant = Color(0xFFe1e3e4);
  
  static const background = Color(0xFFf8f9fa);
  static const onBackground = Color(0xFF191c1d);
  
  static const outline = Color(0xFF6c7b6b);
  static const outlineVariant = Color(0xFFbbcbb9);
  
  static const error = Color(0xFFba1a1a);
  static const errorContainer = Color(0xFFffdad6);
  static const onError = Color(0xFFffffff);
  static const onErrorContainer = Color(0xFF93000a);
  
  static const Color tertiary = Color(0xFF5e5e5e);
  static const Color tertiaryContainer = Color(0xFFb9b8b8);
  static const Color surfaceContainerLowest = Color(0xFFffffff);
  static const surfaceContainerLow = Color(0xFFf3f4f5);
  static const surfaceContainer = Color(0xFFedeeef);
  static const surfaceContainerHigh = Color(0xFFe7e8e9);
  static const surfaceContainerHighest = Color(0xFFe1e3e4);
}

class AppTheme {
  static ThemeData get lightTheme {
    final TextTheme textTheme = GoogleFonts.interTextTheme().copyWith(
      displayLarge: GoogleFonts.inter(
        fontSize: 32,
        height: 40 / 32,
        letterSpacing: -0.64, // -0.02em
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 24,
        height: 32 / 24,
        letterSpacing: -0.24, // -0.01em
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 20,
        height: 28 / 20,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurface,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurface,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.12, // 0.01em
        fontWeight: FontWeight.w500,
        color: AppColors.onSurface,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        height: 14 / 11,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.onErrorContainer,
        background: AppColors.background,
        onBackground: AppColors.onBackground,
      ),
      scaffoldBackgroundColor: AppColors.surface,
      textTheme: textTheme,
      iconTheme: const IconThemeData(
        color: AppColors.onSurface,
      ),
    );
  }
}
