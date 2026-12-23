import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';

class OpenArrowButton extends StatelessWidget {
  const OpenArrowButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      iconSize: 18.r,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.secondaryLight,
        foregroundColor: AppColors.secondary,
      ),
      icon: const AppIcon(AppAssets.iconArrowUpRight),
    );
  }
}
