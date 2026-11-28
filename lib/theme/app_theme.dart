import 'package:flutter/material.dart';

class AppTheme {
  static const Color forestGreen = Color(0xFF536849);
  static const Color oliveGreen = Color(0xFF819568);
  static const Color lightSage = Color(0xFFB7C49D);
  static const Color warmIvory = Color(0xFFFAF6EE);
  static const Color creamWhite = Color(0xFFFFFCF7);
  static const Color sandBeige = Color(0xFFDED4BF);
  static const Color darkEarth = Color(0xFF423E35);
  static const Color stoneGray = Color(0xFF716F64);
  static const Color mutedRed = Color(0xFFB65353);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    colorScheme:
        ColorScheme.fromSeed(
          seedColor: forestGreen,
          brightness: Brightness.light,
        ).copyWith(
          primary: forestGreen,
          onPrimary: Colors.white,
          secondary: oliveGreen,
          secondaryContainer: lightSage,
          onSecondaryContainer: darkEarth,
          surface: creamWhite,
          onSurface: darkEarth,
          onSurfaceVariant: stoneGray,
          outline: sandBeige,
          error: mutedRed,
        ),

    scaffoldBackgroundColor: warmIvory,

    appBarTheme: const AppBarTheme(
      backgroundColor: warmIvory,
      foregroundColor: darkEarth,
      centerTitle: false,
      elevation: 0,
    ),

    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: creamWhite,
      indicatorColor: lightSage,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: forestGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: forestGreen,
      foregroundColor: Colors.white,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: creamWhite,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: sandBeige),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: sandBeige),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: forestGreen, width: 2),
      ),
    ),
  );
}
