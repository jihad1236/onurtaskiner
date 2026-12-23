import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/owner_booking.dart';
import '../providers/venue_owner_controllers.dart';
import '../widgets/overview_header.dart';
import '../widgets/owner_booking_card.dart';
import '../widgets/owner_revenue_card.dart';
import '../widgets/owner_review_tile.dart';
import '../widgets/payment_details_prompt.dart';
import '../widgets/status_chip.dart';

/// Root of the venue owner's Overview tab.
class OverviewScreen extends ConsumerWidget {
  const OverviewScreen({
    required this.userName,
    required this.isVerified,
    required this.onProfile,
    required this.onGoPro,
    required this.onNotifications,
    required this.onAddPaymentDetails,
    required this.onAddVenue,
    required this.onAllBookings,
    required this.onOpenBooking,
    super.key,
  });

  final String userName;
  final bool isVerified;
  final VoidCallback onProfile;
  final VoidCallback onGoPro;
  final VoidCallback onNotifications;
  final VoidCallback onAddPaymentDetails;
  final VoidCallback onAddVenue;
  final VoidCallback onAllBookings;
  final ValueChanged<String> onOpenBooking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final upcoming = [
      for (final booking
          in ref.watch(ownerBookingsProvider).value ?? const <OwnerBooking>[])
        if (booking.status == OwnerBookingStatus.requested ||
            booking.status == OwnerBookingStatus.inProgress)
          booking,
    ]..sort((a, b) => a.date.compareTo(b.date));

    Widget message(String text) => Padding(
      padding: EdgeInsets.symmetric(vertical: 32.h),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: LoadableView(
          value: ref.watch(ownerDashboardProvider),
          onRetry: () => ref.invalidate(ownerDashboardProvider),
          builder: (dashboard) => ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              OverviewHeader(
                userName: userName,
                isVerified: isVerified,
                onProfile: onProfile,
                onGoPro: onGoPro,
                onNotifications: onNotifications,
              ),
              SizedBox(height: 20.h),
              // Earnings take the prompt's place once there are some.
              if (dashboard.revenue.total > 0)
                OwnerRevenueCard(revenue: dashboard.revenue)
              else if (!dashboard.hasPaymentDetails)
                PaymentDetailsPrompt(onTap: onAddPaymentDetails),
              SizedBox(height: 24.h),
              SectionHeader(
                title: AppStrings.upcomingBookings,
                actionLabel: upcoming.isEmpty ? null : AppStrings.exploreAll,
                actionIcon: AppAssets.iconArrowForward,
                onAction: onAllBookings,
              ),
              SizedBox(height: 8.h),
              if (upcoming.isEmpty) message(AppStrings.noUpcomingBookings),
              for (final booking in upcoming.take(3))
                OwnerBookingCard(
                  booking: booking,
                  onTap: () => onOpenBooking(booking.id),
                  trailing: StatusChip(status: booking.status),
                ),
              SizedBox(height: 8.h),
              AppButton(
                label: AppStrings.addVenue,
                icon: Icons.add,
                height: 48,
                onPressed: onAddVenue,
              ),
              SizedBox(height: 24.h),
              SectionHeader(
                title: AppStrings.recentReviews,
                actionLabel: dashboard.reviews.isEmpty
                    ? null
                    : AppStrings.exploreAll,
                actionIcon: AppAssets.iconArrowForward,
                onAction: () => showComingSoon(context),
              ),
              SizedBox(height: 8.h),
              if (dashboard.reviews.isEmpty) message(AppStrings.noReviews),
              for (final review in dashboard.reviews.take(2))
                OwnerReviewTile(review: review),
            ],
          ),
        ),
      ),
    );
  }
}
