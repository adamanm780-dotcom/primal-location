import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

/// Primal Location — Typography
/// DM Serif Display → headlines / display
/// DM Sans          → UI text / body
/// DM Mono          → data / distances / mono labels
///
/// All styles are getters (not const) because GoogleFonts returns non-const.

class PrimalTextStyles {
  PrimalTextStyles._();

  // ── Display (DM Serif Display) ─────────────────────────────────────────────
  static TextStyle get displayXl => GoogleFonts.dmSerifDisplay(
        fontSize: 40,
        fontWeight: FontWeight.w400,
        height: 1.1,
        letterSpacing: -0.5,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get displayLg => GoogleFonts.dmSerifDisplay(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        height: 1.15,
        letterSpacing: -0.3,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get displayMd => GoogleFonts.dmSerifDisplay(
        fontSize: 26,
        fontWeight: FontWeight.w400,
        height: 1.2,
        letterSpacing: -0.2,
        color: PrimalColors.textPrimary,
      );

  // ── Headings (DM Sans) ─────────────────────────────────────────────────────
  static TextStyle get h1 => GoogleFonts.dmSans(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.3,
        letterSpacing: -0.1,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get h2 => GoogleFonts.dmSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get h3 => GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: PrimalColors.textPrimary,
      );

  // ── Body (DM Sans) ─────────────────────────────────────────────────────────
  static TextStyle get bodyLg => GoogleFonts.dmSans(
        fontSize: 17,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get bodyMd => GoogleFonts.dmSans(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get bodySm => GoogleFonts.dmSans(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: PrimalColors.textSecondary,
      );

  // ── Labels & UI text (DM Sans) ─────────────────────────────────────────────
  static TextStyle get labelLg => GoogleFonts.dmSans(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.2,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get labelMd => GoogleFonts.dmSans(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.2,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get labelSm => GoogleFonts.dmSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.2,
        letterSpacing: 0.3,
        color: PrimalColors.textSecondary,
      );

  // ── Caption / Overline ─────────────────────────────────────────────────────
  static TextStyle get caption => GoogleFonts.dmSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: PrimalColors.textTertiary,
      );

  static TextStyle get overline => GoogleFonts.dmSans(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.8,
        color: PrimalColors.textSecondary,
      );

  // ── Monospace / Data (DM Mono) ─────────────────────────────────────────────
  static TextStyle get monoMd => GoogleFonts.dmMono(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: PrimalColors.textPrimary,
      );

  static TextStyle get monoSm => GoogleFonts.dmMono(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: PrimalColors.textSecondary,
      );

  // ── Button ─────────────────────────────────────────────────────────────────
  static TextStyle get buttonLg => GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.1,
      );

  static TextStyle get buttonMd => GoogleFonts.dmSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.1,
      );
}
