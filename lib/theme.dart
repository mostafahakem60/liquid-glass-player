import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color liquidGlassSurface = Color(0x1AFFFFFF);
const Color liquidGlassBorder = Color(0x40FFFFFF);
const Color liquidGlassShadow = Color(0x2A000000);
const Color liquidGlassHighlight = Color(0x33FFFFFF);

ThemeData get liquidGlassTheme {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0A0A0A),
    colorScheme: const ColorScheme.dark(
      surface: liquidGlassSurface,
      primary: Color(0xFF007AFF),
      onPrimary: Colors.white,
      secondary: Color(0xFF5AC8FA),
    ),
    textTheme: GoogleFonts.sfProTextTheme(
      ThemeData.dark().textTheme,
    ).copyWith(
      bodyLarge: GoogleFonts.sfArabic(
        fontSize: 16,
        color: Colors.white,
        height: 1.4,
      ),
      bodyMedium: GoogleFonts.sfArabic(
        fontSize: 14,
        color: Colors.white70,
        height: 1.4,
      ),
      titleLarge: GoogleFonts.sfPro(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      displayLarge: GoogleFonts.sfPro(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
    cardTheme: CardTheme(
      color: liquidGlassSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32),
        side: BorderSide(color: liquidGlassBorder, width: 1.5),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: liquidGlassBorder,
      thickness: 1,
    ),
  );
}
