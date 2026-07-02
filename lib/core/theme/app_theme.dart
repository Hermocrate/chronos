import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF7C3AED);
  static const Color secondary = Color(0xFF0F766E);
  static const Color background = Color(0xFFF5F3FF);
  static const Color darkBackground = Color(0xFF0B1020);

  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.light, secondary: secondary),
      scaffoldBackgroundColor: background,
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      cardTheme: CardThemeData(elevation: 0, color: Colors.white.withOpacity(.94), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26))),
      inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none)),
      navigationRailTheme: const NavigationRailThemeData(backgroundColor: Colors.white, selectedIconTheme: IconThemeData(color: primary), selectedLabelTextStyle: TextStyle(color: primary, fontWeight: FontWeight.w800)),
    );
  }

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.dark, secondary: secondary),
      scaffoldBackgroundColor: darkBackground,
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      cardTheme: CardThemeData(elevation: 0, color: const Color(0xFF172033), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26))),
    );
  }
}
