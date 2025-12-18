import 'package:flutter/material.dart';

class MyTheme {
  // --- LIGHT THEME ---
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF5F7FA),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF2196F3),
      surfaceVariant:  Color(0xFF2196F3),
      // onPrimary: Colors.white,
      secondary: Color(0xFF1976D2),
      onSecondary: Colors.white,
      background: Color(0xFFF5F7FA),
      onBackground: Color(0xFF263238),
      surface: Colors.white,
      onSurface: Color(0xFF263238),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2196F3),
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );

  // --- DARK THEME ---
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F172A),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF2196F3),
      surfaceVariant:  Color(0xFF1E293B),
      onPrimary: Colors.white,
      secondary:  Color(0xFF3B82F6),
      onSecondary: Colors.black,
      background: Color(0xFF0F172A),
      onBackground: Color(0xFFE5E7EB),
      surface: Color(0xFF1E293B),
      onSurface: Color(0xFFE5E7EB)
,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E293B),
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
}