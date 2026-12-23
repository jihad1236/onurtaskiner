import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';

/// Cover photo with the avatar overlapping its lower edge.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.coverImage,
    required this.onBack,
    required this.isFavourite,
    required this.onFavourite,
    this.avatar,
    super.key,
  });

  final String coverImage;
  final String? avatar;
  final VoidCallback onBack;
  final bool isFavourite;
  final VoidCallback onFavourite;

  @override
  Widget build(BuildContext context) {
    final radius = 40.r;

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: radius),
          child: Image.asset(
            coverImage,
            height: 220.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        CircleAvatar(
          radius: radius + 2,
          backgroundColor: AppColors.white,
          child: AppAvatar(image: avatar, radius: radius),
        ),
        Positioned(
          top: 0,
          left: 8.w,
          right: 8.w,
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleBackButton(onPressed: onBack),
                IconButton.filled(
                  onPressed: onFavourite,
                  tooltip: AppStrings.providerFavourite,
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.black.withValues(alpha: 0.4),
                    foregroundColor: AppColors.white,
                  ),
                  icon: isFavourite
                      ? const Icon(Icons.favorite)
                      : const AppIcon(AppAssets.iconHeart),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
