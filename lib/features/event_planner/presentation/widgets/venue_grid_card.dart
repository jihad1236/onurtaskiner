import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/venue.dart';
import 'icon_label.dart';
import 'rating_badge.dart';

/// The narrow card of the two-column venue list.
class VenueGridCard extends StatelessWidget {
  const VenueGridCard({
    required this.venue,
    required this.isFavourite,
    required this.isCompared,
    required this.onFavourite,
    required this.onCompare,
    required this.onOpen,
    super.key,
  });

  final Venue venue;
  final bool isFavourite;
  final bool isCompared;
  final VoidCallback onFavourite;
  final VoidCallback onCompare;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.asset(venue.image, fit: BoxFit.cover),
                    ),
                    Positioned(
                      top: 8.h,
                      left: 8.w,
                      child: RatingBadge(rating: venue.rating),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        onPressed: onFavourite,
                        color: AppColors.white,
                        icon: isFavourite
                            ? const Icon(Icons.favorite, size: 20)
                            : const AppIcon(AppAssets.iconHeart, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      venue.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  if (venue.isVerified) ...[
                    SizedBox(width: 4.w),
                    const AppIcon(
                      AppAssets.iconVerified,
                      size: 14,
                      keepColors: true,
                    ),
                  ],
                ],
              ),
              IconLabel(icon: AppAssets.iconLocationSmall, label: venue.city),
              SizedBox(height: 4.h),
              GestureDetector(
                onTap: onCompare,
                child: Text(
                  isCompared
                      ? AppStrings.removeFromCompare
                      : AppStrings.addToCompare,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.secondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
