import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Define our Figma base colors as constants so they can be reused anywhere
  static const Color primaryColor = Color(0xFFFF385C); // Primary 60
  static const Color neutral100 = Color(0xFF0A0A0A);
  static const Color neutral90 = Color(0xFF3D3F40);
  static const Color neutral80 = Color(0xFF5D5F61);
  static const Color neutral10 = Colors.white;

  // The global ThemeData object
  static ThemeData get lightTheme {
    return ThemeData(
      // Colors extracted from Figma 'Primary Color' and 'Base Color' palettes
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        onPrimary: neutral10,
        surface: neutral10,
        onSurface: neutral100,
      ),
      scaffoldBackgroundColor: neutral10,
      useMaterial3: true,
      
      // Implementing Figma 'Airbnb Cereal' Typography System using Inter as a fallback
      textTheme: TextTheme(
        // Heading 1: 32px, Line Height 42px
        displayLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w600, // Medium/Bold
          height: 42 / 32,
          color: neutral100,
          letterSpacing: 0,
        ),
        // Heading 2: 26px, Line Height 34px
        displayMedium: GoogleFonts.inter(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          height: 34 / 26,
          color: neutral100,
          letterSpacing: 0,
        ),
        // Heading 3: 24px, Line Height 32px
        displaySmall: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 32 / 24,
          color: neutral100,
          letterSpacing: 0,
        ),
        // Heading 4: 22px, Line Height 28px
        headlineMedium: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 28 / 22,
          color: neutral100,
          letterSpacing: 0,
        ),
        // Heading 5: 20px, Line Height 26px
        titleLarge: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 26 / 20,
          color: neutral100,
          letterSpacing: 0,
        ),
        // Large Text (16px, Line Height 22px) - Using Medium weight as default
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 22 / 16,
          color: neutral100,
          letterSpacing: 0,
        ),
        // Medium Text (14px, Line Height 18px)
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 18 / 14,
          color: neutral90,
          letterSpacing: 0,
        ),
        // Small Text (12px, Line Height 16px)
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 16 / 12,
          color: neutral80,
          letterSpacing: 0,
        ),
      ),
    );
  }
}
