import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/booking_queries.dart';
import '../widgets/booking_summary.dart';
import '../widgets/booking_venue_header.dart';

class BookingDetailsScreen extends ConsumerWidget {
  const BookingDetailsScreen({
    required this.bookingId,
    required this.onBack,
    required this.onInviteGuest,
    required this.onGuestList,
    required this.onProceedToPayment,
    this.bottomNavigationBar,
    super.key,
  });

  final String bookingId;
  final VoidCallback onBack;
  final VoidCallback onInviteGuest;
  final VoidCallback onGuestList;

  /// Offered only while the deposit is unpaid.
  final VoidCallback onProceedToPayment;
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
              title: AppStrings.bookingDetails,
              onBack: onBack,
            ),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                children: [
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
                    onPressed: onInviteGuest,
                  ),
                  SizedBox(height: 10.h),
                  AppButton(
                    label: AppStrings.guestList,
                    outlined: true,
                    onPressed: onGuestList,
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
