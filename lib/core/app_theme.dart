import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final primary = isDark ? const Color(0xFF457AED) : const Color(0xFF0E3A99);
    final background = isDark ? const Color(0xFF000F30) : const Color(0xFFF4F7FF);
    final base = ThemeData(brightness: brightness, useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: brightness,
      ).copyWith(
        primary: primary,
        onPrimary: Colors.white,
        surface: isDark ? const Color(0xFF001440) : Colors.white,
        onSurface: isDark ? Colors.white : const Color(0xFF1C1C1C),
        onSurfaceVariant: isDark ? const Color(0xFFD6D6D6) : const Color(0xFF686868),
        outline: isDark ? const Color(0xFF002D8F) : const Color(0xFFF0F0F0),
      ),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
    );
  }
}