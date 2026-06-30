import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    fontFamily: GoogleFonts.plusJakartaSans().fontFamily,

    scaffoldBackgroundColor: const Color(0xFFF2F8FA),

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF18B7B5),
      brightness: Brightness.light,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: .35),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: .4)),
      ),
    ),
  );
}
