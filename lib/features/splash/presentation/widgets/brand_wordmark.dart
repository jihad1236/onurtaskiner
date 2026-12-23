import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';

/// The app name in its gradient lettering.
class BrandWordmark extends StatelessWidget {
  const BrandWordmark({super.key});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: AppColors.brandTextGradient.createShader,
      child: Text(
        AppStrings.appName,
        style: GoogleFonts.sansitaSwashed(
          fontSize: 48.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),
      ),
    );
  }
}
