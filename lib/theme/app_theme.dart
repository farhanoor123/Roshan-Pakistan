import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0B2A2E);
  static const Color surface = Color(0xFF123A3F);
  static const Color track = Color(0xFF24494E);
  static const Color chipBorder = Color(0xFF35595E);
  static const Color muted = Color(0xFF9DBBBD);
  static const Color text = Color(0xFFF2FAF8);
  static const Color accent = Color(0xFF3DDC97);
  static const Color onAccent = Color(0xFF04231A);
  static const Color coral = Color(0xFFFF8A6B);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        onPrimary: AppColors.onAccent,
        surface: AppColors.surface,
        onSurface: AppColors.text,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
    );
  }
}