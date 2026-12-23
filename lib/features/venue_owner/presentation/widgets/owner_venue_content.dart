import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/info_panel.dart';
import '../../../../core/widgets/outline_pill_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/owned_venue.dart';
import '../../domain/entities/owner_booking.dart';
import '../../domain/entities/owner_review.dart';
import '../providers/venue_owner_controllers.dart';
import 'owner_booking_card.dart';
import 'owner_revenue_card.dart';
import 'owner_review_tile.dart';
import 'price_dialog.dart';
import 'venue_calendar.dart';
import 'venue_cover_header.dart';

class OwnerVenueContent extends ConsumerStatefulWidget {
  const OwnerVenueContent({
    required this.venue,
    required this.onBack,
    required this.onEdit,
    required this.onOpenBooking,
    required this.onAllBookings,
    super.key,
  });

  final OwnedVenue venue;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final ValueChanged<String> onOpenBooking;
  final VoidCallback onAllBookings;

  @override
  ConsumerState<OwnerVenueContent> createState() => _OwnerVenueContentState();
}

class _OwnerVenueContentState extends ConsumerState<OwnerVenueContent> {
  DateTime _date = DateUtils.dateOnly(DateTime.now());

  Future<void> _setPrice() async {
    final price = await askPrice(
      context,
      current: widget.venue.datePrices[_date],
    );
    if (price == null || !mounted) return;
    final failure = await ref
        .read(ownedVenuesProvider.notifier)
        .setDatePrice(widget.venue.id, _date, price);
    if (mounted) showFailure(context, failure);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final venue = widget.venue;
    final dashboard = ref.watch(ownerDashboardProvider).value;
    final requests = [
      for (final booking
          in ref.watch(ownerBookingsProvider).value ?? const <OwnerBooking>[])
        if (booking.venueId == venue.id &&
            booking.status == OwnerBookingStatus.requested)
          booking,
    ];
    final reviews = [
      for (final review in dashboard?.reviews ?? const <OwnerReview>[])
        if (review.venueId == venue.id) review,
    ];
    final price = venue.datePrices[_date];

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        VenueCoverHeader(
          image: venue.coverImage ?? AppAssets.venueHall,
          title: AppStrings.venueDetails,
          onBack: widget.onBack,
          action: IconButton(
            onPressed: () => showComingSoon(context),
            tooltip: AppStrings.view360,
            icon: const AppIcon(AppAssets.iconView360, color: AppColors.white),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(venue.name, style: theme.textTheme.titleLarge),
                  ),
                  OutlinePillButton(
                    label: AppStrings.editLabel,
                    icon: Icons.edit,
                    onPressed: widget.onEdit,
                  ),
                ],
              ),
              if (venue.reviewCount > 0)
                Row(
                  children: [
                    const AppIcon(
                      AppAssets.iconStar,
                      size: 14,
                      color: AppColors.secondary,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${venue.rating.toStringAsFixed(1)} '
                      '(${venue.reviewCount} reviews)',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              Row(
                children: [
                  const AppIcon(AppAssets.iconLocationSmall, size: 14),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      venue.location,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    '${venue.guests} ${AppStrings.guestsSuffix}',
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ),
              if (venue.amenities.isNotEmpty) ...[
                SizedBox(height: 12.h),
                Text(
                  AppStrings.venueAmenities,
                  style: theme.textTheme.titleMedium,
                ),
                Wrap(
                  spacing: 8.w,
                  children: [
                    for (final amenity in venue.amenities)
                      Chip(label: Text(amenity)),
                  ],
                ),
              ],
              if (dashboard != null) ...[
                SizedBox(height: 16.h),
                OwnerRevenueCard(revenue: dashboard.revenue),
              ],
              SizedBox(height: 20.h),
              VenueCalendar(
                selected: _date,
                booked: venue.bookedDates,
                onSelected: (date) => setState(() => _date = date),
              ),
              SizedBox(height: 12.h),
              InfoPanel(
                highlightValues: true,
                rows: [
                  (AppStrings.selectedDate, Formatters.date(_date)),
                  (
                    AppStrings.priceLabel,
                    price == null
                        ? AppStrings.notSet
                        : Formatters.currency(price.toDouble()),
                  ),
                ],
              ),
              Center(
                child: OutlinePillButton(
                  label: AppStrings.setPrice,
                  icon: Icons.attach_money,
                  onPressed: _setPrice,
                ),
              ),
              SizedBox(height: 16.h),
              Text(AppStrings.decoration, style: theme.textTheme.titleMedium),
              SizedBox(height: 8.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: AppImage(
                  venue.planImage ?? AppAssets.decorationPlan,
                  width: double.infinity,
                  height: 200.h,
                ),
              ),
              for (final entry in venue.decorations.entries) ...[
                SizedBox(height: 12.h),
                Text(entry.key, style: theme.textTheme.labelLarge),
                Wrap(
                  spacing: 8.w,
                  children: [
                    for (final option in entry.value) Chip(label: Text(option)),
                  ],
                ),
              ],
              SizedBox(height: 20.h),
              SectionHeader(
                title: AppStrings.bookingRequests,
                actionLabel: requests.isEmpty ? null : AppStrings.exploreAll,
                actionIcon: AppAssets.iconArrowForward,
                onAction: widget.onAllBookings,
              ),
              SizedBox(height: 8.h),
              if (requests.isEmpty)
                Text(AppStrings.noRequests, style: theme.textTheme.bodyMedium),
              for (final booking in requests)
                OwnerBookingCard(
                  booking: booking,
                  onTap: () => widget.onOpenBooking(booking.id),
                  // Accepting needs a price, so it happens on the details.
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.secondary,
                    ),
                    onPressed: () => widget.onOpenBooking(booking.id),
                    child: const Text(AppStrings.accept),
                  ),
                ),
              SizedBox(height: 20.h),
              Text(AppStrings.recentReviews, style: theme.textTheme.titleLarge),
              SizedBox(height: 12.h),
              if (reviews.isEmpty)
                Text(AppStrings.noReviews, style: theme.textTheme.bodyMedium),
              for (final review in reviews) OwnerReviewTile(review: review),
            ],
          ),
        ),
      ],
    );
  }
}
