import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';

/// Header photo of a venue with back and favourite buttons.
class VenueCover extends StatelessWidget {
  const VenueCover({
    required this.image,
    required this.isFavourite,
    required this.onBack,
    required this.onFavourite,
    super.key,
  });

  final String image;
  final bool isFavourite;
  final VoidCallback onBack;
  final VoidCallback onFavourite;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          image,
          height: 300.h,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          right: 12.w,
          bottom: 12.h,
          child: AppIcon(
            AppAssets.iconView360,
            size: 32.r,
            color: AppColors.white,
          ),
        ),
        SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: onBack,
                color: AppColors.white,
                icon: const AppIcon(AppAssets.iconArrowBack, size: 32),
              ),
              IconButton(
                onPressed: onFavourite,
                color: AppColors.white,
                icon: isFavourite
                    ? const Icon(Icons.favorite)
                    : const AppIcon(AppAssets.iconHeart),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
