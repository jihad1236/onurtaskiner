import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../responsive/sizer.dart';
import '../theme/app_colors.dart';
import '../utils/coming_soon.dart';
import 'app_icon.dart';

/// Static map picture. Replace with a live map once a map SDK is chosen.
class MapPreview extends StatelessWidget {
  const MapPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        children: [
          Image.asset(
            AppAssets.map,
            height: 200.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            right: 8.w,
            bottom: 8.h,
            child: IconButton.filled(
              onPressed: () => showComingSoon(context),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.secondary,
              ),
              icon: const AppIcon(AppAssets.iconMyLocation),
            ),
          ),
        ],
      ),
    );
  }
}
