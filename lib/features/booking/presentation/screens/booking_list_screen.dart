import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/booking_queries.dart';
import '../widgets/booking_list_content.dart';

/// The Booking tab.
class BookingListScreen extends ConsumerWidget {
  const BookingListScreen({
    required this.onAddBooking,
    required this.onOpenBooking,
    super.key,
  });

  final VoidCallback onAddBooking;
  final ValueChanged<String> onOpenBooking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const AppPageBar(title: AppStrings.booking),
      body: LoadableView(
        value: ref.watch(bookingsProvider),
        onRetry: () => ref.invalidate(bookingsProvider),
        builder: (bookings) => Column(
          children: [
            Expanded(
              child: bookings.isEmpty
                  ? const EmptyState(
                      title: AppStrings.noBookings,
                      icon: AppAssets.iconCalendar,
                    )
                  : BookingListContent(
                      bookings: bookings,
                      onOpen: onOpenBooking,
                    ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
              child: AppButton(
                label: AppStrings.addBooking,
                icon: Icons.add,
                onPressed: onAddBooking,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
