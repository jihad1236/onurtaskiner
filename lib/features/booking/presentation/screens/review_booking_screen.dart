import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/booking_timeline.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../models/booking_ui.dart';
import '../providers/booking_queries.dart';
import '../widgets/booking_summary.dart';
import '../widgets/booking_venue_header.dart';

/// Shown after the form, before paying the deposit.
class ReviewBookingScreen extends ConsumerWidget {
  const ReviewBookingScreen({
    required this.bookingId,
    required this.onBack,
    required this.onProceedToPayment,
    required this.onInviteGuest,
    this.onCompare,
    this.bottomNavigationBar,
    super.key,
  });

  final String bookingId;
  final VoidCallback onBack;
  final VoidCallback onProceedToPayment;
  final VoidCallback onInviteGuest;
  final VoidCallback? onCompare;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(bookingDetailsProvider(bookingId));

    return Scaffold(
      // The cover photo carries the back button once it has loaded.
      appBar: details.hasValue
          ? null
          : AppPageBar(title: AppStrings.startBooking, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: details,
        onRetry: () => ref.invalidate(bookingDetailsProvider(bookingId)),
        builder: (details) => ListView(
          padding: EdgeInsets.zero,
          children: [
            BookingVenueHeader(
              venue: details.venue,
              title: AppStrings.startBooking,
              onBack: onBack,
              onCompare: onCompare,
            ),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                children: [
                  BookingTimeline(
                    reached: details.booking.status.timelineSteps,
                  ),
                  SizedBox(height: 16.h),
                  BookingSummary(details: details),
                  SizedBox(height: 24.h),
                  if (details.paid == 0) ...[
                    AppButton(
                      label: AppStrings.proceedToPayment,
                      onPressed: onProceedToPayment,
                    ),
                    SizedBox(height: 10.h),
                  ],
                  AppButton(
                    label: AppStrings.inviteGuest,
                    outlined: true,
                    onPressed: onInviteGuest,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
