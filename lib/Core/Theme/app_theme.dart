import 'package:flutter/material.dart';

class AppTheme {
  // -------- Palette --------
  static const Color lightBg = Color(0xFFFFF4E1);
  static const Color primaryBlue = Color(0xFF2E4C8C);
  static const Color accentRed = Color(0xFFFA2D1A);

  // -------- LIGHT THEME --------
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: lightBg,

    colorScheme: const ColorScheme.light(
      primary: primaryBlue,
      onPrimary: Colors.white,

      secondary: accentRed,
      onSecondary: Colors.white,

      surface: Colors.white,
      onSurface: Colors.black87,

      error: accentRed,
      onError: Colors.white,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: primaryBlue,
      // foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: primaryBlue.withOpacity(0.08),
      selectedColor: primaryBlue,
      labelStyle: const TextStyle(color: Colors.black),
      secondaryLabelStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );

  // -------- DARK THEME --------
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // IMPORTANT:
    // Using DEFAULT dark background (no custom scaffoldBackgroundColor)
    colorScheme: const ColorScheme.dark(
      primary: primaryBlue,
      onPrimary: Colors.white,

      secondary: accentRed,
      onSecondary: Colors.white,

      error: accentRed,
      onError: Colors.black,
    ),

    appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
    ),
  );
}
