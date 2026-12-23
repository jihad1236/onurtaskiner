import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/map_preview.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/venue_details.dart';
import 'amenity_chip.dart';
import 'icon_label.dart';
import 'review_tile.dart';
import 'venue_title_row.dart';

/// Everything below the cover photo.
class VenueDetailsContent extends StatelessWidget {
  const VenueDetailsContent({
    required this.details,
    this.onCompare,
    this.onBook,
    super.key,
  });

  final VenueDetails details;
  final VoidCallback? onCompare;
  final VoidCallback? onBook;

  @override
  Widget build(BuildContext context) {
    final venue = details.venue;
    final theme = Theme.of(context);
    void comingSoon() => showComingSoon(context);

    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VenueTitleRow(venue: venue, onSetPrice: comingSoon),
          SizedBox(height: 16.h),
          const SectionHeader(title: AppStrings.amenities),
          SizedBox(height: 8.h),
          Wrap(
            spacing: 8.w,
            children: [
              for (final amenity in venue.amenities)
                AmenityChip(amenity: amenity),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onCompare ?? comingSoon,
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.secondary,
              ),
              child: const Text(AppStrings.compare),
            ),
          ),
          const SectionHeader(title: AppStrings.description),
          SizedBox(height: 8.h),
          Text(venue.description, style: theme.textTheme.bodyMedium),
          SizedBox(height: 24.h),
          const SectionHeader(title: AppStrings.location),
          SizedBox(height: 8.h),
          IconLabel(icon: AppAssets.iconLocation, label: venue.city),
          SizedBox(height: 8.h),
          const MapPreview(),
          SizedBox(height: 24.h),
          const SectionHeader(title: AppStrings.reviewsTitle),
          SizedBox(height: 12.h),
          for (final review in details.reviews) ...[
            ReviewTile(review: review),
            SizedBox(height: 16.h),
          ],
          TextButton.icon(
            onPressed: comingSoon,
            style: TextButton.styleFrom(foregroundColor: AppColors.secondary),
            iconAlignment: IconAlignment.end,
            icon: const AppIcon(AppAssets.iconArrowForward, size: 16),
            label: const Text(AppStrings.exploreAll),
          ),
          SizedBox(height: 16.h),
          AppButton(label: AppStrings.bookNow, onPressed: onBook ?? comingSoon),
        ],
      ),
    );
  }
}
