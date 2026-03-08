import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFFEF4444);     // Red
  static const Color secondary = Color(0xFF3B82F6);   // Blue
  static const Color accent = Color(0xFF10B981);      // Green (success/complete)
  static const Color warning = Color(0xFFF59E0B);     // Amber
  static const Color surface = Color(0xFFF9FAFB);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);

  static const List<Color> categoryColors = [
    Color(0xFFEF4444), // Cardio
    Color(0xFF3B82F6), // Strength
    Color(0xFF10B981), // Flexibility
    Color(0xFFF59E0B), // HIIT
    Color(0xFF8B5CF6), // Yoga
    Color(0xFFF97316), // Sports
    Color(0xFF06B6D4), // Swimming
    Color(0xFFEC4899), // Dance
  ];

  static LinearGradient get heroGradient => const LinearGradient(
        colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get blueGradient => const LinearGradient(
        colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static List<BoxShadow> get cardShadow => [
        BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 4)),
      ];

  static List<BoxShadow> get softShadow => [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2)),
      ];

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        surface: surface,
      ),
    );
    return base.copyWith(
      scaffoldBackgroundColor: surface,
      textTheme: base.textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          fontSize: 20,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primary.withOpacity(0.15),
      ),
    );
  }
}
