import 'package:flutter/material.dart';

/// Primal Location — Design Token System
/// Style: "Editorial Naturalism"
/// All values are single source of truth. Never hard-code colours, spacing
/// or radii elsewhere — always reference these tokens.

class PrimalColors {
  PrimalColors._();

  // ── Brand ──────────────────────────────────────────────────────────────────
  static const primary = Color(0xFF2D4A2D);       // Deep forest green
  static const primaryLight = Color(0xFF3D6B3D);  // Hover / pressed state
  static const primaryMuted = Color(0xFFE8F0E8);  // Soft tint for backgrounds

  static const secondary = Color(0xFFC17F3C);     // Warm amber
  static const secondaryLight = Color(0xFFD4954E);
  static const secondaryMuted = Color(0xFFF5EDE0);

  // ── Background ─────────────────────────────────────────────────────────────
  static const bgBase = Color(0xFFF7F4EE);        // Warm off-white (app bg)
  static const bgSurface = Color(0xFFFFFFFF);     // Cards, sheets
  static const bgElevated = Color(0xFFFAF8F3);    // Slightly lifted surfaces
  static const bgOverlay = Color(0x80000000);     // Modal scrim

  // ── Text ───────────────────────────────────────────────────────────────────
  static const textPrimary = Color(0xFF1A1A14);   // Almost-black warm
  static const textSecondary = Color(0xFF5C5C4A); // Secondary labels
  static const textTertiary = Color(0xFF9C9C84);  // Placeholder / disabled
  static const textInverse = Color(0xFFF7F4EE);   // On dark backgrounds

  // ── Semantic ───────────────────────────────────────────────────────────────
  static const success = Color(0xFF2D6A2D);
  static const successMuted = Color(0xFFE8F5E8);
  static const warning = Color(0xFFC17F3C);       // Reuses amber
  static const warningMuted = Color(0xFFFFF3E0);
  static const error = Color(0xFFB72929);
  static const errorMuted = Color(0xFFFDE8E8);
  static const info = Color(0xFF2D4A6A);
  static const infoMuted = Color(0xFFE8EFF5);

  // ── Safety ─────────────────────────────────────────────────────────────────
  static const safetyBg = Color(0xFFFFF8E1);      // Safety warning background
  static const safetyBorder = Color(0xFFFFCC02);  // Safety warning border
  static const safetyIcon = Color(0xFFF59E0B);    // Warning icon

  // ── Map markers ────────────────────────────────────────────────────────────
  static const markerDefault = primary;
  static const markerRohmilch = Color(0xFF4A7C4A);
  static const markerWildfleisch = Color(0xFF6B4226);
  static const markerDemeter = Color(0xFF2D5A8E);
  static const markerMilchautomat = Color(0xFF5C8A6B);

  // ── Border / Divider ───────────────────────────────────────────────────────
  static const border = Color(0xFFE8E4DA);
  static const borderStrong = Color(0xFFCDC9BE);
  static const divider = Color(0xFFF0ECE4);
}

class PrimalSpacing {
  PrimalSpacing._();

  static const xxs = 4.0;
  static const xs = 8.0;
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
  static const huge = 64.0;

  // Page horizontal padding
  static const pagePadding = EdgeInsets.symmetric(horizontal: md);
  static const pageTop = EdgeInsets.only(top: lg);
}

class PrimalRadius {
  PrimalRadius._();

  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 28.0;
  static const full = 999.0;

  static const cardRadius = BorderRadius.all(Radius.circular(lg));
  static const chipRadius = BorderRadius.all(Radius.circular(full));
  static const bottomSheetRadius = BorderRadius.vertical(top: Radius.circular(xxl));
  static const buttonRadius = BorderRadius.all(Radius.circular(md));
}

class PrimalDuration {
  PrimalDuration._();

  static const instant = Duration(milliseconds: 50);
  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 250);
  static const slow = Duration(milliseconds: 400);
  static const verySlow = Duration(milliseconds: 600);
}

class PrimalShadows {
  PrimalShadows._();

  static final card = [
    BoxShadow(
      color: PrimalColors.textPrimary.withOpacity(0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static final cardHover = [
    BoxShadow(
      color: PrimalColors.textPrimary.withOpacity(0.10),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static final mapMarker = [
    BoxShadow(
      color: Colors.black26,
      blurRadius: 6,
      offset: const Offset(0, 2),
    ),
  ];
}
