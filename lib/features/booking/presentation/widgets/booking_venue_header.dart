import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../domain/entities/booking_venue.dart';
import 'booking_amenity_chip.dart';

/// Cover photo, name, rating and amenities of the venue being booked.
class BookingVenueHeader extends StatelessWidget {
  const BookingVenueHeader({
    required this.venue,
    required this.title,
    required this.onBack,
    this.onCompare,
    super.key,
  });

  final BookingVenue venue;
  final String title;
  final VoidCallback onBack;
  final VoidCallback? onCompare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            Image.asset(
              venue.cover,
              height: 220.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SafeArea(
              bottom: false,
              child: Row(
                children: [
                  SizedBox(width: 12.w),
                  CircleBackButton(onPressed: onBack),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  // Balances the back button so the title stays centred.
                  SizedBox(width: 60.w),
                ],
              ),
            ),
            Positioned(
              right: 12.w,
              bottom: 12.h,
              child: AppIcon(
                AppAssets.iconView360,
                size: 28.r,
                color: AppColors.white,
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(venue.name, style: theme.textTheme.titleLarge),
                  ),
                  SizedBox(width: 6.w),
                  const AppIcon(
                    AppAssets.iconVerified,
                    size: 16,
                    keepColors: true,
                  ),
                  const Spacer(),
                  FilledButton.tonalIcon(
                    onPressed: () => showComingSoon(context),
                    style: FilledButton.styleFrom(
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                      foregroundColor: gold,
                    ),
                    icon: const AppIcon(AppAssets.iconDollar, size: 16),
                    label: const Text(AppStrings.setPrice),
                  ),
                ],
              ),
              Row(
                children: [
                  const AppIcon(
                    AppAssets.iconStar,
                    size: 14,
                    color: AppColors.secondary,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '${venue.rating} (${venue.reviewCount} '
                    '${AppStrings.reviews})',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Text(AppStrings.amenities, style: theme.textTheme.titleMedium),
              Wrap(
                spacing: 8.w,
                children: [
                  for (final amenity in venue.amenities)
                    BookingAmenityChip(amenity: amenity),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: onCompare ?? () => showComingSoon(context),
                  style: TextButton.styleFrom(foregroundColor: gold),
                  child: const Text(AppStrings.compare),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
