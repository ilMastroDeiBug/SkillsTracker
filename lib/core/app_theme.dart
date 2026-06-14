import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

/// Premium dark theme — Zinc/Slate neutrals with Emerald singular accent.
///
/// Design principles (from design-taste-frontend-v1):
/// - DESIGN_VARIANCE: 8 — Asymmetric, bold layouts
/// - MOTION_INTENSITY: 6 — Spring physics, fluid CSS transitions
/// - VISUAL_DENSITY: 4 — Clean spacing, daily app mode
///
/// Color rules:
/// - No purple/neon (THE LILA BAN)
/// - No pure black — off-black zinc-950
/// - No oversaturated accents — desaturated emerald
/// - Glassmorphism with inner refraction borders
/// - No emojis — icons only
class AppTheme {
  AppTheme._();

  // ──── Color Tokens (Zinc/Slate Base + Emerald Accent) ────
  static const Color background = Color(0xFF09090B);       // zinc-950
  static const Color surface = Color(0xFF18181B);           // zinc-900
  static const Color surfaceLight = Color(0xFF27272A);      // zinc-800
  static const Color surfaceGlass = Color(0x0AFFFFFF);      // white 4%
  static const Color borderSubtle = Color(0x0FFFFFFF);      // white 6%
  static const Color borderGlass = Color(0x1AFFFFFF);       // white 10%
  static const Color innerHighlight = Color(0x14FFFFFF);    // white 8%

  static const Color primary = Color(0xFF10B981);           // emerald-500
  static const Color primaryMuted = Color(0xFF059669);      // emerald-600
  static const Color primarySubtle = Color(0x1A10B981);     // emerald 10%

  static const Color textPrimary = Color(0xFFFAFAFA);       // zinc-50
  static const Color textSecondary = Color(0xFFA1A1AA);     // zinc-400
  static const Color textHint = Color(0xFF52525B);          // zinc-600
  static const Color textMuted = Color(0xFF71717A);         // zinc-500

  static const Color error = Color(0xFFEF4444);             // red-500 (desaturated)
  static const Color warning = Color(0xFFF59E0B);           // amber-500
  static const Color divider = Color(0xFF27272A);           // zinc-800

  // Module accent colors — desaturated, elegant
  static const Color accentMtb = Color(0xFF22D3EE);         // cyan-400
  static const Color accentGym = Color(0xFFF97316);         // orange-500
  static const Color accentProductivity = Color(0xFF6366F1); // indigo-500
  static const Color accentLifestyle = Color(0xFFEC4899);    // pink-500

  // ──── Spacing Tokens ────
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // ──── Border Radius ────
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double radiusXxl = 24.0;
  static const double radiusFull = 100.0;

  // ──── Glassmorphism Decoration ────
  /// True frosted glass with inner refraction border.
  /// Use with ClipRRect + BackdropFilter for the blur effect.
  static BoxDecoration get glassDecoration => BoxDecoration(
        color: surfaceGlass,
        borderRadius: BorderRadius.circular(radiusXl),
        border: Border.all(color: borderGlass, width: 1),
        boxShadow: const [
          // Inner highlight simulation
          BoxShadow(
            color: Color(0x0AFFFFFF),
            blurRadius: 0,
            spreadRadius: 0,
            offset: Offset(0, 1),
          ),
          // Diffusion shadow
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 40,
            spreadRadius: -15,
            offset: Offset(0, 20),
          ),
        ],
      );

  /// Elevated glass with stronger presence.
  static BoxDecoration get glassElevatedDecoration => BoxDecoration(
        color: const Color(0x14FFFFFF), // white 8%
        borderRadius: BorderRadius.circular(radiusXl),
        border: Border.all(color: borderGlass, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0AFFFFFF),
            blurRadius: 0,
            spreadRadius: 0,
            offset: Offset(0, 1),
          ),
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 40,
            spreadRadius: -10,
            offset: Offset(0, 20),
          ),
        ],
      );

  /// Solid surface card — used where blur is not needed.
  static BoxDecoration get solidCardDecoration => BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(radiusXl),
        border: Border.all(color: borderSubtle, width: 1),
      );

  /// Accent-bordered card for active modules.
  static BoxDecoration accentCardDecoration(Color accent) => BoxDecoration(
        color: accent.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(radiusXl),
        border: Border.all(color: accent.withValues(alpha: 0.2), width: 1),
      );

  // ──── Glass Widget Helper ────
  /// Wraps a child in a ClipRRect + BackdropFilter for true glassmorphism.
  static Widget glassContainer({
    required Widget child,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    double blurAmount = 24.0,
    BoxDecoration? decoration,
  }) {
    return Container(
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radiusXl),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurAmount,
            sigmaY: blurAmount,
          ),
          child: Container(
            padding: padding ?? const EdgeInsets.all(spacingMd),
            decoration: decoration ?? glassDecoration,
            child: child,
          ),
        ),
      ),
    );
  }

  // ──── ThemeData ────
  static ThemeData get darkTheme {
    final baseTextTheme =
        GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: primaryMuted,
        surface: surface,
        error: error,
        onPrimary: Color(0xFF09090B),
        onSecondary: Color(0xFF09090B),
        onSurface: textPrimary,
        onError: Colors.white,
      ),
      textTheme: baseTextTheme.copyWith(
        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.0,
          height: 1.0,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: textPrimary,
          height: 1.6,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: textSecondary,
          height: 1.5,
        ),
        bodySmall: baseTextTheme.bodySmall?.copyWith(
          color: textHint,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
        labelSmall: baseTextTheme.labelSmall?.copyWith(
          color: textMuted,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.5,
        ),
        iconTheme: const IconThemeData(color: textPrimary),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusXl),
          side: const BorderSide(color: borderSubtle, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: spacingMd,
          vertical: spacingSm + spacingXs,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        hintStyle: const TextStyle(color: textHint, fontSize: 14),
        labelStyle: const TextStyle(color: textSecondary),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: background,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceLight,
        contentTextStyle: const TextStyle(color: textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: divider,
        thickness: 1,
      ),
    );
  }
}
