import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// LIVWEL PREMIUM FITNESS ARENA — Design Tokens
/// Palette pulled directly from the brand mark: deep black canvas,
/// a single hot-crimson accent, and bone-white type. No secondary
/// accent colors are introduced — the red carries every call to action.
class AppColors {
  AppColors._();

  // Core
  static const Color background = Color(0xFF0A0A0A); // near-black canvas
  static const Color surface = Color(0xFF151515); // cards / sheets
  static const Color surfaceRaised = Color(0xFF1F1F1F); // raised cards, inputs
  static const Color stroke = Color(0xFF2B2B2B); // hairline dividers/borders

  // Brand red (sampled from the logo silhouettes)
  static const Color primary = Color(0xFFD2122E); // hot crimson — CTAs
  static const Color primaryDeep = Color(0xFF8C0A1F); // shadow/gradient end
  static const Color primaryBright = Color(0xFFFF3B52); // hover/active glow

  // Type
  static const Color textPrimary = Color(0xFFF7F5F3); // bone white
  static const Color textSecondary = Color(0xFFA8A6A4); // muted grey
  static const Color textDisabled = Color(0xFF5C5A58);

  // Status (kept desaturated so red stays the only "loud" color)
  static const Color success = Color(0xFF3DBE76);
  static const Color warning = Color(0xFFE0A53D);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryDeep, Colors.black],
  );

  static const LinearGradient redButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBright, primary],
  );
}

class AppTheme {
  AppTheme._();

  // Display face: condensed, heavy, athletic — used sparingly for hero
  // numbers and titles, exactly the way the logo's bold wordmark reads.
  static TextStyle display(double size, {Color? color, double? letterSpacing}) =>
      GoogleFonts.bebasNeue(
        fontSize: size,
        color: color ?? AppColors.textPrimary,
        letterSpacing: letterSpacing ?? 1.2,
        height: 1.0,
      );

  // Body / UI face: clean grotesk for everything readable.
  static TextStyle body(double size,
          {Color? color, FontWeight? weight, double? height}) =>
      GoogleFonts.manrope(
        fontSize: size,
        color: color ?? AppColors.textPrimary,
        fontWeight: weight ?? FontWeight.w500,
        height: height ?? 1.3,
      );

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      colorScheme: base.colorScheme.copyWith(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        secondary: AppColors.primaryBright,
        surface: AppColors.surface,
        error: AppColors.primaryBright,
        onPrimary: AppColors.textPrimary,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: GoogleFonts.manropeTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: display(24, color: AppColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.stroke, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.stroke,
        thickness: 1,
        space: 1,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.manrope(fontWeight: FontWeight.w700, fontSize: 15),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.stroke),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.primaryBright),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceRaised,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        hintStyle: body(14, color: AppColors.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primaryBright,
        unselectedItemColor: AppColors.textSecondary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary
              : Colors.transparent,
        ),
        side: const BorderSide(color: AppColors.stroke, width: 1.4),
      ),
    );
  }
}
