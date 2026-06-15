import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  // ── Light ──────────────────────────────────────────────────────────────────
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        tertiary: AppColors.tertiary,
        onTertiary: AppColors.onTertiary,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: AppColors.onTertiaryContainer,
        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.onErrorContainer,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
        inverseSurface: AppColors.inverseSurface,
        onInverseSurface: AppColors.inverseOnSurface,
        inversePrimary: AppColors.inversePrimary,
        surfaceTint: AppColors.surfaceTint,
      ),
      textTheme: GoogleFonts.interTextTheme(),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
    );
  }

  // ── Dark ───────────────────────────────────────────────────────────────────
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFBDC2FF),
        onPrimary: Color(0xFF000767),
        primaryContainer: Color(0xFF343D96),
        onPrimaryContainer: Color(0xFFE0E0FF),
        secondary: Color(0xFFC6C6C7),
        onSecondary: Color(0xFF303132),
        secondaryContainer: Color(0xFF454747),
        onSecondaryContainer: Color(0xFFE2E2E2),
        tertiary: Color(0xFFFFB59D),
        onTertiary: Color(0xFF561E04),
        tertiaryContainer: Color(0xFF7B2E12),
        onTertiaryContainer: Color(0xFFFFDBD0),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        errorContainer: Color(0xFF93000A),
        onErrorContainer: Color(0xFFFFDAD6),
        surface: Color(0xFF131318),
        onSurface: Color(0xFFE5E1E9),
        onSurfaceVariant: Color(0xFFC6C5D4),
        outline: Color(0xFF90909E),
        outlineVariant: Color(0xFF46464F),
        inverseSurface: Color(0xFFE5E1E9),
        onInverseSurface: Color(0xFF303036),
        inversePrimary: Color(0xFF4C56AF),
        surfaceTint: Color(0xFFBDC2FF),
      ),
      textTheme: GoogleFonts.interTextTheme(
          ThemeData(brightness: Brightness.dark).textTheme),
      scaffoldBackgroundColor: const Color(0xFF131318),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      cardColor: const Color(0xFF1E1E24),
      dialogBackgroundColor: const Color(0xFF1E1E24),
      dividerColor: const Color(0xFF46464F),
      inputDecorationTheme: const InputDecorationTheme(
        fillColor: Color(0xFF1E1E24),
        filled: true,
      ),
    );
  }
}