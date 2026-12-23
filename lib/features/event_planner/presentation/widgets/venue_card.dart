import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/venue.dart';
import 'icon_label.dart';
import 'rating_badge.dart';

class VenueCard extends StatelessWidget {
  const VenueCard({
    required this.venue,
    required this.isFavourite,
    required this.onFavourite,
    required this.onCompare,
    required this.onViewDetails,
    super.key,
  });

  final Venue venue;
  final bool isFavourite;
  final VoidCallback onFavourite;
  final VoidCallback onCompare;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 250.w,
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(venue.image, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 10.h,
                  left: 10.w,
                  child: RatingBadge(rating: venue.rating),
                ),
                Positioned(
                  top: 2.h,
                  right: 2.w,
                  child: IconButton(
                    onPressed: onFavourite,
                    color: AppColors.white,
                    // Figma has only the outline, so the filled heart is Material.
                    icon: isFavourite
                        ? const Icon(Icons.favorite)
                        : const AppIcon(AppAssets.iconHeart),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Text(venue.name, style: theme.textTheme.titleMedium),
          IconLabel(icon: AppAssets.iconLocationSmall, label: venue.city),
          GestureDetector(
            onTap: onCompare,
            child: Text(
              AppStrings.addToCompare,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.secondary,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                IconLabel(
                  label: '${venue.capacity} ${AppStrings.guestsSuffix}',
                ),
                FilledButton(
                  onPressed: onViewDetails,
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: const Text(AppStrings.viewDetails),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
