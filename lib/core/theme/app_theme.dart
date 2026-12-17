import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const emerald = Color(0xFF00B875);
  static const ink = Color(0xFF172B25);
  static const background = Color(0xFFF5F6FA);
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: emerald, primary: emerald, surface: Colors.white),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(backgroundColor: background, foregroundColor: ink, elevation: 0),
        inputDecorationTheme: InputDecorationTheme(
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
          backgroundColor: emerald, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        )),
      );
}
