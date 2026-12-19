import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Yaadein's Archival Atlas & Heritage Field Journal visual system.
class YaadeinColors {
  const YaadeinColors._();

  static const Color parchment = Color(0xFFF6F1E7);
  static const Color card = Color(0xFFFFFBF3);
  static const Color cardMuted = Color(0xFFEEE6D8);
  static const Color border = Color(0xFFE0D5C2);
  static const Color ink = Color(0xFF182032);
  static const Color inkMuted = Color(0xFF566074);
  static const Color terracotta = Color(0xFFB84A2F);
  static const Color terracottaDark = Color(0xFF8F351F);
  static const Color brass = Color(0xFFC48F2D);
  static const Color brassSoft = Color(0xFFF4E7CA);
  static const Color indigo = Color(0xFF283A5E);

  // Canonical mineral pigment tag colors.
  static const Color tagHistorical = Color(0xFFB84A2F);
  static const Color tagFood = Color(0xFFC76D1F);
  static const Color tagNature = Color(0xFF2E6F56);
  static const Color tagCulture = Color(0xFF334878);
  static const Color tagFun = Color(0xFF1F7A8C);
}

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: YaadeinColors.parchment,
      colorScheme: ColorScheme.fromSeed(
        seedColor: YaadeinColors.terracotta,
        primary: YaadeinColors.terracotta,
        onPrimary: Colors.white,
        secondary: YaadeinColors.indigo,
        onSecondary: Colors.white,
        surface: YaadeinColors.card,
        onSurface: YaadeinColors.ink,
        surfaceContainerHighest: YaadeinColors.cardMuted,
        outlineVariant: YaadeinColors.border,
      ),
    );

    final bodyTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: YaadeinColors.ink,
      displayColor: YaadeinColors.ink,
    );

    return base.copyWith(
      textTheme: bodyTheme.copyWith(
        displayLarge: GoogleFonts.fraunces(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: YaadeinColors.ink,
          letterSpacing: -0.6,
          height: 1.08,
        ),
        displaySmall: GoogleFonts.fraunces(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: YaadeinColors.ink,
          letterSpacing: -0.4,
          height: 1.12,
        ),
        headlineMedium: GoogleFonts.fraunces(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: YaadeinColors.ink,
          letterSpacing: -0.2,
          height: 1.2,
        ),
        titleLarge: GoogleFonts.fraunces(
          fontSize: 19,
          fontWeight: FontWeight.w600,
          color: YaadeinColors.ink,
          height: 1.22,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: YaadeinColors.ink,
        ),
        bodyLarge: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: YaadeinColors.ink,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 13.5,
          fontWeight: FontWeight.w400,
          color: YaadeinColors.inkMuted,
          height: 1.45,
        ),
        labelSmall: GoogleFonts.jetBrainsMono(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: YaadeinColors.inkMuted,
          letterSpacing: 0.4,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: YaadeinColors.parchment,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.fraunces(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: YaadeinColors.ink,
        ),
        iconTheme: const IconThemeData(color: YaadeinColors.ink),
      ),
      cardTheme: CardThemeData(
        color: YaadeinColors.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: YaadeinColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: YaadeinColors.card,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: YaadeinColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: YaadeinColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: YaadeinColors.terracotta,
            width: 1.8,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: YaadeinColors.terracotta,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}
