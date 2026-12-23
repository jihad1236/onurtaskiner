import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../responsive/sizer.dart';

/// Roboto text theme. Widgets read it from `Theme.of(context).textTheme`.
TextTheme buildTextTheme({
  required Color primary,
  required Color secondary,
  required Color disabled,
}) {
  TextStyle style(double size, FontWeight weight, Color color) =>
      GoogleFonts.roboto(fontSize: size.sp, fontWeight: weight, color: color);

  return TextTheme(
    displayLarge: style(57, FontWeight.w700, primary),
    displayMedium: style(45, FontWeight.w600, primary),
    displaySmall: style(36, FontWeight.w500, primary),
    headlineLarge: style(32, FontWeight.w700, primary),
    headlineMedium: style(28, FontWeight.w600, primary),
    headlineSmall: style(24, FontWeight.w500, primary),
    titleLarge: style(22, FontWeight.w600, primary),
    titleMedium: style(16, FontWeight.w500, primary),
    titleSmall: style(14, FontWeight.w500, secondary),
    bodyLarge: style(16, FontWeight.w400, primary),
    bodyMedium: style(14, FontWeight.w400, secondary),
    bodySmall: style(12, FontWeight.w400, secondary),
    labelLarge: style(14, FontWeight.w600, primary),
    labelMedium: style(12, FontWeight.w500, secondary),
    labelSmall: style(11, FontWeight.w500, disabled),
  );
}
