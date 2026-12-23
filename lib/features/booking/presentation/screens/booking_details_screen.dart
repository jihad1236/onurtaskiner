import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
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
    this.onCompare,
    this.bottomNavigationBar,
    super.key,
  });

  final String bookingId;
  final VoidCallback onBack;
  final VoidCallback onInviteGuest;
  final VoidCallback onGuestList;

  /// Offered only while the deposit is unpaid.
  final VoidCallback onProceedToPayment;
  final VoidCallback? onCompare;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(bookingDetailsProvider(bookingId));

    return Scaffold(
      // The cover photo carries the back button once it has loaded.
      appBar: details.hasValue
          ? null
          : AppPageBar(title: AppStrings.bookingDetails, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: details,
        onRetry: () => ref.invalidate(bookingDetailsProvider(bookingId)),
        builder: (details) => ListView(
          padding: EdgeInsets.zero,
          children: [
            BookingVenueHeader(
              venue: details.venue,
              title: AppStrings.bookingDetails,
              onBack: onBack,
              onCompare: onCompare,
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
