import 'package:flutter/material.dart';

/// Centralized color palette and Material 3 theme for the Yoga Asana Guide app.
class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFFF9F6F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color sandSurface = Color(0xFFF2ECE1);
  static const Color imageBackdrop = Color(0xFFF5F1EA);

  static const Color primarySage = Color(0xFF2D5A4C);
  static const Color accentTerracotta = Color(0xFFC86D51);
  static const Color textPrimary = Color(0xFF1F2A24);
  static const Color textSecondary = Color(0xFF5A6860);
  static const Color borderSoft = Color(0xFFE4DDD0);

  // Semantic colors for the four core yoga guidance pillars
  static const Color whyAccent = Color(0xFF2D6A4F);
  static const Color whyBg = Color(0xFFEBF4EE);

  static const Color whenAccent = Color(0xFFB57614);
  static const Color whenBg = Color(0xFFFDF4E3);

  static const Color avoidAccent = Color(0xFFB84A39);
  static const Color avoidBg = Color(0xFFFCECE9);

  static const Color howAccent = Color(0xFF355C7D);
  static const Color howBg = Color(0xFFECF2F7);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primarySage,
      primary: primarySage,
      secondary: accentTerracotta,
      surface: surface,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: borderSoft),
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: sandSurface,
        selectedColor: primarySage,
        labelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
          side: const BorderSide(color: borderSoft),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: const TextStyle(color: textSecondary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: borderSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: borderSoft),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primarySage, width: 1.5),
        ),
      ),
    );
  }
}
