import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../domain/entities/owned_venue.dart';

class OwnedVenueCard extends StatelessWidget {
  const OwnedVenueCard({
    required this.venue,
    required this.onViewDetails,
    super.key,
  });

  final OwnedVenue venue;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: AppImage(
                  venue.coverImage ?? AppAssets.venueHall,
                  width: double.infinity,
                  height: 180.h,
                ),
              ),
              if (venue.reviewCount > 0)
                Positioned(
                  left: 10.w,
                  top: 10.h,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Row(
                      children: [
                        Text(
                          venue.rating.toStringAsFixed(1),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        const AppIcon(
                          AppAssets.iconStar,
                          size: 12,
                          color: AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                ),
              Positioned(
                right: 8.w,
                top: 8.h,
                child: IconButton.filled(
                  onPressed: () => showComingSoon(context),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.black,
                    minimumSize: const Size.square(28),
                    padding: EdgeInsets.zero,
                  ),
                  icon: const AppIcon(AppAssets.iconHeart, size: 14),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(venue.name, style: theme.textTheme.titleMedium),
          Row(
            children: [
              const AppIcon(AppAssets.iconLocationSmall, size: 14),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(venue.location, style: theme.textTheme.bodySmall),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Text(
                '${venue.guests} ${AppStrings.guestsSuffix}',
                style: theme.textTheme.labelMedium,
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: AppButton(
                  label: AppStrings.viewDetails,
                  height: 44,
                  backgroundColor: theme.colorScheme.secondary,
                  onPressed: onViewDetails,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
