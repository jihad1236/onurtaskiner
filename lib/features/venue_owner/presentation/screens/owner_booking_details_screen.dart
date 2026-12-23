import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/venue_owner_controllers.dart';
import '../widgets/owner_booking_content.dart';

class OwnerBookingDetailsScreen extends ConsumerWidget {
  const OwnerBookingDetailsScreen({
    required this.bookingId,
    required this.onBack,
    required this.onMessage,
    this.bottomNavigationBar,
    super.key,
  });

  final String bookingId;
  final VoidCallback onBack;
  final VoidCallback onMessage;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.bookingDetails, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(ownerBookingsProvider),
        onRetry: () => ref.invalidate(ownerBookingsProvider),
        builder: (bookings) {
          for (final booking in bookings) {
            if (booking.id == bookingId) {
              return OwnerBookingContent(
                booking: booking,
                onMessage: onMessage,
              );
            }
          }
          return const EmptyState(title: AppStrings.bookingNotFound);
        },
      ),
    );
  }
}
