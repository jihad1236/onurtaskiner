import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../domain/entities/owner_booking.dart';
import '../providers/venue_owner_controllers.dart';
import '../widgets/owner_booking_card.dart';

/// Root of the venue owner's Booking tab.
class OwnerBookingsScreen extends ConsumerStatefulWidget {
  const OwnerBookingsScreen({required this.onOpenBooking, super.key});

  final ValueChanged<String> onOpenBooking;

  @override
  ConsumerState<OwnerBookingsScreen> createState() =>
      _OwnerBookingsScreenState();
}

class _OwnerBookingsScreenState extends ConsumerState<OwnerBookingsScreen> {
  bool _newestFirst = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const AppPageBar(title: AppStrings.bookingLabel),
      body: LoadableView(
        value: ref.watch(ownerBookingsProvider),
        onRetry: () => ref.invalidate(ownerBookingsProvider),
        builder: (bookings) {
          if (bookings.isEmpty) {
            return const EmptyState(
              icon: AppAssets.iconCalendar,
              title: AppStrings.noBookings,
            );
          }
          final sorted = [...bookings]
            ..sort(
              (a, b) => _newestFirst
                  ? b.date.compareTo(a.date)
                  : a.date.compareTo(b.date),
            );
          const sections = {
            OwnerBookingStatus.requested: AppStrings.bookingRequests,
            OwnerBookingStatus.inProgress: AppStrings.inProgress,
            OwnerBookingStatus.completed: AppStrings.completed,
          };

          return ListView(
            padding: EdgeInsets.all(20.r),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.bookingList,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  PopupMenuButton<bool>(
                    initialValue: _newestFirst,
                    onSelected: (value) => setState(() => _newestFirst = value),
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: true,
                        child: Text(AppStrings.sortNewest),
                      ),
                      PopupMenuItem(
                        value: false,
                        child: Text(AppStrings.sortOldest),
                      ),
                    ],
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Text(AppStrings.sortBy),
                          Icon(Icons.sort, size: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              for (final MapEntry(key: status, value: title)
                  in sections.entries)
                if (sorted.any((booking) => booking.status == status)) ...[
                  SizedBox(height: 16.h),
                  Text(title, style: theme.textTheme.titleMedium),
                  SizedBox(height: 12.h),
                  for (final booking in sorted)
                    if (booking.status == status)
                      OwnerBookingCard(
                        booking: booking,
                        onTap: () => widget.onOpenBooking(booking.id),
                        trailing: TextButton(
                          // Navy links would vanish on the dark card.
                          style: TextButton.styleFrom(
                            foregroundColor: theme.colorScheme.secondary,
                          ),
                          onPressed: () => widget.onOpenBooking(booking.id),
                          child: const Text(AppStrings.viewDetails),
                        ),
                      ),
                ],
            ],
          );
        },
      ),
    );
  }
}
