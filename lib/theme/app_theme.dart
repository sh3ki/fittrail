import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // FitTrail — Forest Trail Palette
  static const Color primary = Color(0xFF2D6A4F);      // Forest green
  static const Color accent = Color(0xFFE9C46A);        // Warm sand
  static const Color dark = Color(0xFF264653);           // Charcoal
  static const Color secondary = Color(0xFF52B788);      // Light green
  static const Color error = Color(0xFFE76F51);          // Burnt orange
  static const Color success = Color(0xFF40916C);        // Sage success
  static const Color surface = Color(0xFFF6F7F4);        // Off-white green tint
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF264653);
  static const Color textSecondary = Color(0xFF8FA3A0);
  static const Color divider = Color(0xFFEEF0EC);

  static const List<Color> categoryColors = [
    Color(0xFFE76F51), // Cardio
    Color(0xFF2D6A4F), // Strength
    Color(0xFF52B788), // Flexibility
    Color(0xFFE9C46A), // HIIT
    Color(0xFF7B68EE), // Yoga
    Color(0xFF2A9D8F), // Sports
  ];

  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: const Color(0xFF264653).withOpacity(0.06),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        primary: primary,
        secondary: secondary,
        surface: surface,
      ),
      scaffoldBackgroundColor: surface,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 20,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
    );
  }
}
