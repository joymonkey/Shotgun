import 'package:flutter/material.dart';

class AppTheme {
  // Asphalt & Cockpit Dark Palette (matches Android/iOS #101216 splash screen)
  static const Color asphaltDeep = Color(0xFF101216);
  static const Color cockpitSurface = Color(0xFF181C22);
  static const Color cockpitElevated = Color(0xFF212730);
  static const Color hairlineBorder = Color(0xFF2B323E);

  // Purposeful Automotive & Highway Sign Accents
  static const Color interstateGreen = Color(0xFF1E8E5A);
  static const Color interstateGreenBright = Color(0xFF34D399);
  static const Color halogenAmber = Color(0xFFF59E0B);
  static const Color plateRed = Color(0xFFE03131);
  static const Color plateBlue = Color(0xFF3B82F6);

  // Typography Colors
  static const Color textPrimary = Color(0xFFF1F3F5);
  static const Color textSecondary = Color(0xFF9AA4B2);
  static const Color textMuted = Color(0xFF6B7686);

  /// Non-jittering tabular numerals for timers, odometers, hours, and drive numbers.
  static TextStyle tabularStyle({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.bold,
    Color color = textPrimary,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  /// Uppercase cockpit section label style.
  static const TextStyle sectionLabelStyle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.3,
    color: textSecondary,
  );

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: interstateGreen,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFF143D2B),
      onPrimaryContainer: interstateGreenBright,
      secondary: halogenAmber,
      onSecondary: Color(0xFF101216),
      secondaryContainer: Color(0xFF3B2B0E),
      onSecondaryContainer: Color(0xFFFCD34D),
      surface: cockpitSurface,
      onSurface: textPrimary,
      surfaceContainerHighest: cockpitElevated,
      outline: hairlineBorder,
      error: plateRed,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: asphaltDeep,
      primaryColor: interstateGreen,
      colorScheme: colorScheme,
      dividerColor: hairlineBorder,
      dividerTheme: const DividerThemeData(
        color: hairlineBorder,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: asphaltDeep,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.6,
        ),
        headlineSmall: TextStyle(
          color: textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: textPrimary, fontSize: 15, height: 1.4),
        bodyMedium: TextStyle(color: textSecondary, fontSize: 13.5, height: 1.4),
        labelLarge: TextStyle(
          color: textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        color: cockpitSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: hairlineBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: interstateGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: const BorderSide(color: hairlineBorder, width: 1.2),
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cockpitElevated,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: const TextStyle(color: textSecondary),
        hintStyle: const TextStyle(color: textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: hairlineBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: hairlineBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: interstateGreenBright, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: cockpitElevated,
        selectedColor: interstateGreen.withValues(alpha: 0.25),
        checkmarkColor: interstateGreenBright,
        side: const BorderSide(color: hairlineBorder),
        labelStyle: const TextStyle(color: textPrimary, fontSize: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cockpitSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: interstateGreen.withValues(alpha: 0.22),
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: interstateGreenBright,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: interstateGreenBright, size: 24);
          }
          return const IconThemeData(color: textSecondary, size: 23);
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cockpitSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: hairlineBorder),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cockpitElevated,
        contentTextStyle: const TextStyle(color: textPrimary, fontSize: 14),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: hairlineBorder),
        ),
      ),
    );
  }
}
