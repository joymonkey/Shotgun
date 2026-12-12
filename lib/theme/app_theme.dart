import 'package:flutter/material.dart';
import '../config/app_config.dart';

class AppTheme {
  // High-contrast dark slate theme as requested
  static const Color slateBackground = Color(0xFF1A1C1E);
  static const Color slateSurface = Color(0xFF2A2D31);
  static const Color textPrimary = Color(0xFFE3E2E6);
  static const Color textSecondary = Color(0xFFC4C6D0);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: slateBackground,
      primaryColor: activeConfig.primaryBrandColor,
      colorScheme: ColorScheme.dark(
        primary: activeConfig.primaryBrandColor,
        secondary: activeConfig.secondaryBrandColor,
        surface: slateSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: slateBackground,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: textPrimary, fontSize: 32, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: textPrimary, fontSize: 22, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: textPrimary, fontSize: 16),
        bodyMedium: TextStyle(color: textSecondary, fontSize: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: activeConfig.primaryBrandColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56), // Large touch targets
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      cardTheme: CardThemeData(
        color: slateSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
