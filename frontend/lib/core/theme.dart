import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Paleta de Cores
  static const Color darkBg = Color(0xFF050505);
  static const Color darkSurface = Color(0xFF0D0D0D);
  static const Color darkCard = Color(0xFF141414);
  
  static const Color lightBg = Color(0xFFF9FAFB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF3F4F6);

  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color primaryBlueHover = Color(0xFF3B82F6);
  static const Color accentPurple = Color(0xFFA855F7);
  static const Color accentGreen = Color(0xFF10B981);
  static const Color textMuted = Color(0xFF9CA3AF);

  // Tema Escuro (Padrão)
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: darkBg,
      cardColor: darkCard,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
        titleLarge: GoogleFonts.outfit(
          fontSize: 20, 
          fontWeight: FontWeight.bold, 
          color: Colors.white
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 36, 
          fontWeight: FontWeight.bold, 
          color: Colors.white
        ),
      ),
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        secondary: accentPurple,
        surface: darkSurface,
        background: darkBg,
        onPrimary: Colors.white,
        error: Colors.redAccent,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }

  // Tema Claro
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: lightBg,
      cardColor: lightCard,
      textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme).copyWith(
        titleLarge: GoogleFonts.outfit(
          fontSize: 20, 
          fontWeight: FontWeight.bold, 
          color: Colors.black87
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 36, 
          fontWeight: FontWeight.bold, 
          color: Colors.black87
        ),
      ),
      colorScheme: const ColorScheme.light(
        primary: primaryBlue,
        secondary: accentPurple,
        surface: lightSurface,
        background: lightBg,
        onPrimary: Colors.white,
        error: Colors.red,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
