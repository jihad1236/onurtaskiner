import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Whether the user's accent has replaced the default navy and gold.
extension AccentScheme on ColorScheme {
  bool get isTinted => primary != AppColors.primary;
}

/// Light and dark themes, built from one recipe so they cannot drift apart.
///
/// With the default navy accent, highlights are gold. Any other accent takes
/// over both, as in the pink design.
abstract final class AppTheme {
  static ThemeData light([Color accent = AppColors.primary]) => _build(
    scheme: ColorScheme.light(
      primary: accent,
      onPrimary: AppColors.white,
      secondary: _highlight(accent),
      onSecondary: AppColors.white,
      tertiary: _link(accent),
      onTertiary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      surface: AppColors.lightBackground,
      onSurface: AppColors.lightTextPrimary,
      surfaceContainerHighest: AppColors.lightSurfaceVariant,
      outline: AppColors.lightBorder,
    ),
    divider: AppColors.lightDivider,
    textSecondary: AppColors.lightTextSecondary,
    textDisabled: AppColors.lightTextDisabled,
    overlayStyle: SystemUiOverlayStyle.dark,
  );

  static ThemeData dark([Color accent = AppColors.primary]) => _build(
    scheme: ColorScheme.dark(
      primary: accent,
      onPrimary: AppColors.white,
      secondary: _highlight(accent),
      onSecondary: AppColors.white,
      tertiary: _link(accent),
      onTertiary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      surface: AppColors.darkBackground,
      onSurface: AppColors.darkTextPrimary,
      surfaceContainerHighest: AppColors.darkSurfaceVariant,
      outline: AppColors.darkBorder,
    ),
    divider: AppColors.darkDivider,
    textSecondary: AppColors.darkTextSecondary,
    textDisabled: AppColors.darkTextDisabled,
    overlayStyle: SystemUiOverlayStyle.light,
  );

  static Color _highlight(Color accent) =>
      accent == AppColors.primary ? AppColors.secondary : accent;

  static Color _link(Color accent) =>
      accent == AppColors.primary ? AppColors.accent : accent;

  static ThemeData _build({
    required ColorScheme scheme,
    required Color divider,
    required Color textSecondary,
    required Color textDisabled,
    required SystemUiOverlayStyle overlayStyle,
  }) {
    final textTheme = buildTextTheme(
      primary: scheme.onSurface,
      secondary: textSecondary,
      disabled: textDisabled,
    );

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      dividerColor: divider,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: AppColors.transparent,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle: overlayStyle,
      ),
      // The pink design keeps the selected tab navy, which would vanish on the
      // dark bar.
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: !scheme.isTinted
            ? scheme.secondary
            : scheme.brightness == Brightness.light
            ? AppColors.primary
            : scheme.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: scheme.isTinted
              ? scheme.primary.withValues(alpha: 0.12)
              : scheme.surfaceContainerHighest,
          disabledForegroundColor: scheme.isTinted
              ? scheme.primary.withValues(alpha: 0.4)
              : textDisabled,
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        errorMaxLines: 3,
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
        hintStyle: textTheme.bodyMedium,
        floatingLabelStyle: TextStyle(color: textSecondary),
        border: border(scheme.outline),
        enabledBorder: border(scheme.outline),
        focusedBorder: border(scheme.primary, 1.4),
        errorBorder: border(scheme.error),
        focusedErrorBorder: border(scheme.error, 1.4),
      ),
    );
  }
}
