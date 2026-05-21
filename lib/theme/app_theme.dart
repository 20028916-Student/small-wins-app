import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens ported directly from the Small Wins HTML mockup.
/// Keep this file as the single source of truth for colours, radii, and text styles.
class AppTheme {
  AppTheme._();

  // Brand / accent
  static const Color accent = Color(0xFF5B8CFF);
  static const Color accentLight = Color(0x225B8CFF); // 13% opacity
  static const Color accentFaint = Color(0x105B8CFF); // 6% opacity

  // Habit category colours (matches CATALOGUE in the HTML)
  static const Color blue = Color(0xFF5B8CFF);
  static const Color green = Color(0xFF22C55E);
  static const Color orange = Color(0xFFFF7A3D);
  static const Color purple = Color(0xFFA855F7);
  static const Color teal = Color(0xFF14B8A6);
  static const Color pink = Color(0xFFEC4899);

  // Surfaces (light mode)
  static const Color bg = Color(0xFFF2FDF9);
  static const Color card = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2F5F2);
  static const Color subtle = Color(0xFFF5FDFB);

  // Text
  static const Color text = Color(0xFF0F1A18);
  static const Color muted = Color(0xFF6B8880);

  // Status
  static const Color danger = Color(0xFFEF4444);

  // Radii
  static const double radius = 10.0;     // sharp default
  static const double radiusLg = 14.0;
  static const double radiusXl = 18.0;   // rounded variant

  // Spacing scale
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16;
  static const double s18 = 18;
  static const double s20 = 20;
  static const double s24 = 24;

  /// Text styles using Plus Jakarta Sans
  static TextStyle h1() => GoogleFonts.plusJakartaSans(
        fontSize: 24, fontWeight: FontWeight.w800, color: text, letterSpacing: -0.5,
      );
  static TextStyle h2() => GoogleFonts.plusJakartaSans(
        fontSize: 20, fontWeight: FontWeight.w800, color: text, letterSpacing: -0.3,
      );
  static TextStyle h3() => GoogleFonts.plusJakartaSans(
        fontSize: 16, fontWeight: FontWeight.w800, color: text,
      );
  static TextStyle body() => GoogleFonts.plusJakartaSans(
        fontSize: 14, fontWeight: FontWeight.w500, color: text,
      );
  static TextStyle bodyBold() => GoogleFonts.plusJakartaSans(
        fontSize: 14, fontWeight: FontWeight.w700, color: text,
      );
  static TextStyle small() => GoogleFonts.plusJakartaSans(
        fontSize: 12, fontWeight: FontWeight.w500, color: muted,
      );
  static TextStyle tiny() => GoogleFonts.plusJakartaSans(
        fontSize: 10, fontWeight: FontWeight.w700, color: muted, letterSpacing: 0.8,
      );

  /// Build the MaterialApp theme
  static ThemeData themeData() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        primary: accent,
        surface: card,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: card,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}
