import 'package:flutter/material.dart';

abstract final class AppColors {
  // ─── Brand ─────────────────────────────────────────────
  static const Color primary = Color(0xFF003366);
  static const Color primaryLight = Color(0xFFB0C0D0);
  static const Color secondary = Color(0xFFD4AF37);
  static const Color secondaryLight = Color(0xFFFBF7EB);
  static const Color accent = Color(0xFF2F6BFF);

  // ─── Picked accents ────────────────────────────────────
  static const Color pink = Color(0xFFFF2D55);
  static const Color swatchGreen = Color(0xFF34C759);
  static const Color swatchRed = Color(0xFFFF3B30);
  static const Color swatchBlue = Color(0xFF007AFF);
  static const Color swatchPurple = Color(0xFFAF52DE);
  static const Color swatchOrange = Color(0xFFFF9500);
  static const Color swatchMint = Color(0xFF00C7BE);
  static const Color swatchBrown = Color(0xFFA2845E);

  // ─── Status ────────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ─── Light Theme ───────────────────────────────────────
  static const Color lightBackground = Color(0xFFF4F4F4);
  static const Color lightSurfaceVariant = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFC0C0C0);
  static const Color lightDivider = Color(0xFFE0E0E0);

  static const Color lightTextPrimary = Color(0xFF333333);
  static const Color lightTextSecondary = Color(0xFF666666);
  static const Color lightTextDisabled = Color(0xFFA1A1A1);

  // ─── Dark Theme ────────────────────────────────────────
  static const Color darkBackground = Color(0xFF161616);
  static const Color darkSurfaceVariant = Color(0xFF32383D);
  static const Color darkBorder = Color(0xFF8A8A8A);
  static const Color darkDivider = Color(0xFF32383D);
  static const Color darkNavBar = Color(0xFF1D2A35);

  static const Color darkTextPrimary = Color(0xFFEBEBEB);
  static const Color darkTextSecondary = Color(0xFFAFB1B6);
  static const Color darkTextDisabled = Color(0xFF8A8A8A);

  // ─── Neutral ───────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);

  // ─── Gradients ─────────────────────────────────────────
  static const Gradient brandTextGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4A86E8), primary],
  );

  static const Gradient premiumGradient = LinearGradient(
    colors: [Color(0xFF00102B), Color(0xFF003399)],
  );

  static const Gradient photoScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [transparent, Color(0xE600152E)],
    stops: [0.45, 1],
  );

  // ─── Highlights ────────────────────────────────────────
  static const Color unreadSurface = Color(0xFFDEEAFF);
  static const Gradient revenueGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, Color(0xFF0066CC)],
  );
}
