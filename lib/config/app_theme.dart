import 'package:flutter/material.dart';

class SignVisionTheme {
  static const Color bgDark1 = Color(0xFF050912);
  static const Color bgDark2 = Color(0xFF0C1628);
  static const Color bgDark3 = Color(0xFF07101C);

  static const Color emerald = Color(0xFF22C55E);
  static const Color emeraldDark = Color(0xFF15803D);
  static const Color cyan = Color(0xFF06B6D4);
  static const Color amber = Color(0xFFF59E0B);
  static const Color purple = Color(0xFFA855F7);
  static const Color rose = Color(0xFFF43F5E);

  static const Color glassSurface = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x28FFFFFF);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark1,
      colorScheme: const ColorScheme.dark(
        primary: emerald,
        secondary: cyan,
        tertiary: amber,
        surface: Color(0xFF0C1628),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.1,
        ),
      ),
      cardTheme: CardThemeData(
        color: glassSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: glassBorder, width: 1),
        ),
      ),
    );
  }
}
