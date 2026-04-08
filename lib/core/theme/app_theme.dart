import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'text_styles.dart';
import 'tokens.dart';

class PrimalTheme {
  PrimalTheme._();

  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);

    return base.copyWith(
      colorScheme: ColorScheme.light(
        primary: PrimalColors.primary,
        onPrimary: PrimalColors.textInverse,
        secondary: PrimalColors.secondary,
        onSecondary: PrimalColors.textInverse,
        surface: PrimalColors.bgSurface,
        onSurface: PrimalColors.textPrimary,
        background: PrimalColors.bgBase,
        onBackground: PrimalColors.textPrimary,
        error: PrimalColors.error,
        onError: Colors.white,
        outline: PrimalColors.border,
        surfaceVariant: PrimalColors.bgElevated,
      ),
      scaffoldBackgroundColor: PrimalColors.bgBase,
      dividerColor: PrimalColors.divider,

      // ── AppBar ──────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: PrimalColors.bgBase,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: PrimalColors.border.withOpacity(0.5),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: PrimalTextStyles.h2,
        iconTheme: const IconThemeData(
          color: PrimalColors.textPrimary,
          size: 24,
        ),
      ),

      // ── Bottom Navigation ───────────────────────────────────────────────────
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: PrimalColors.bgSurface,
        selectedItemColor: PrimalColors.primary,
        unselectedItemColor: PrimalColors.textTertiary,
        selectedLabelStyle: PrimalTextStyles.labelSm,
        unselectedLabelStyle: PrimalTextStyles.labelSm,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // ── Cards ───────────────────────────────────────────────────────────────
      cardTheme: const CardThemeData(
        color: PrimalColors.bgSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: PrimalRadius.cardRadius,
          side: BorderSide(color: PrimalColors.border),
        ),
        margin: EdgeInsets.zero,
      ),

      // ── Input / Search ──────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PrimalColors.bgElevated,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: PrimalSpacing.md,
          vertical: PrimalSpacing.sm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PrimalRadius.md),
          borderSide: const BorderSide(color: PrimalColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PrimalRadius.md),
          borderSide: const BorderSide(color: PrimalColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PrimalRadius.md),
          borderSide: const BorderSide(
            color: PrimalColors.primary,
            width: 1.5,
          ),
        ),
        hintStyle: PrimalTextStyles.bodyMd.copyWith(
          color: PrimalColors.textTertiary,
        ),
      ),

      // ── Elevated Button ─────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: PrimalColors.primary,
          foregroundColor: PrimalColors.textInverse,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: PrimalSpacing.xl,
            vertical: PrimalSpacing.md,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: PrimalRadius.buttonRadius,
          ),
          textStyle: PrimalTextStyles.buttonLg,
        ),
      ),

      // ── Text Button ─────────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: PrimalColors.primary,
          textStyle: PrimalTextStyles.buttonMd,
          padding: const EdgeInsets.symmetric(
            horizontal: PrimalSpacing.sm,
            vertical: PrimalSpacing.xs,
          ),
        ),
      ),

      // ── Outlined Button ─────────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: PrimalColors.primary,
          side: const BorderSide(color: PrimalColors.primary),
          padding: const EdgeInsets.symmetric(
            horizontal: PrimalSpacing.xl,
            vertical: PrimalSpacing.md,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: PrimalRadius.buttonRadius,
          ),
          textStyle: PrimalTextStyles.buttonLg,
        ),
      ),

      // ── Chip ────────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: PrimalColors.bgElevated,
        selectedColor: PrimalColors.primaryMuted,
        labelStyle: PrimalTextStyles.labelMd,
        side: const BorderSide(color: PrimalColors.border),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(
          horizontal: PrimalSpacing.sm,
          vertical: PrimalSpacing.xxs,
        ),
      ),

      // ── Bottom Sheet ────────────────────────────────────────────────────────
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: PrimalColors.bgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: PrimalRadius.bottomSheetRadius,
        ),
        elevation: 0,
      ),

      // ── Dialog ──────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: PrimalColors.bgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PrimalRadius.xl),
        ),
        elevation: 0,
        titleTextStyle: PrimalTextStyles.h2,
        contentTextStyle: PrimalTextStyles.bodyMd,
      ),

      // ── Snackbar ────────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: PrimalColors.textPrimary,
        contentTextStyle: PrimalTextStyles.bodyMd.copyWith(
          color: PrimalColors.textInverse,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PrimalRadius.md),
        ),
      ),

      // ── Text theme via Google Fonts ─────────────────────────────────────────
      textTheme: GoogleFonts.dmSansTextTheme(base.textTheme).copyWith(
        displayLarge: PrimalTextStyles.displayXl,
        displayMedium: PrimalTextStyles.displayLg,
        displaySmall: PrimalTextStyles.displayMd,
        headlineLarge: PrimalTextStyles.h1,
        headlineMedium: PrimalTextStyles.h2,
        headlineSmall: PrimalTextStyles.h3,
        bodyLarge: PrimalTextStyles.bodyLg,
        bodyMedium: PrimalTextStyles.bodyMd,
        bodySmall: PrimalTextStyles.bodySm,
        labelLarge: PrimalTextStyles.labelLg,
        labelMedium: PrimalTextStyles.labelMd,
        labelSmall: PrimalTextStyles.labelSm,
      ),
    );
  }
}
