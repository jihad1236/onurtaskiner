import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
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
    this.bottomNavigationBar,
    super.key,
  });

  final String bookingId;
  final VoidCallback onBack;
  final VoidCallback onProceedToPayment;
  final VoidCallback onInviteGuest;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(bookingDetailsProvider(bookingId)),
        onRetry: () => ref.invalidate(bookingDetailsProvider(bookingId)),
        builder: (details) => ListView(
          padding: EdgeInsets.zero,
          children: [
            BookingVenueHeader(
              venue: details.venue,
              title: AppStrings.startBooking,
              onBack: onBack,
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
