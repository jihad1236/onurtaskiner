import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_status.dart';
import '../models/booking_sort.dart';
import 'booking_card.dart';

/// Bookings split into the ones still running and the finished ones.
class BookingListContent extends StatefulWidget {
  const BookingListContent({
    required this.bookings,
    required this.onOpen,
    super.key,
  });

  final List<Booking> bookings;
  final ValueChanged<String> onOpen;

  @override
  State<BookingListContent> createState() => _BookingListContentState();
}

class _BookingListContentState extends State<BookingListContent> {
  var _sort = BookingSort.date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = _sort.apply(widget.bookings);
    final sections = {
      AppStrings.inProgress: sorted.where(
        (booking) => booking.status != BookingStatus.completed,
      ),
      AppStrings.timelineCompleted: sorted.where(
        (booking) => booking.status == BookingStatus.completed,
      ),
    };

    final heading = theme.colorScheme.isTinted
        ? theme.colorScheme.primary
        : null;

    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.bookingList,
                style: theme.textTheme.titleLarge?.copyWith(color: heading),
              ),
            ),
            PopupMenuButton<BookingSort>(
              initialValue: _sort,
              onSelected: (sort) => setState(() => _sort = sort),
              itemBuilder: (_) => [
                for (final sort in BookingSort.values)
                  PopupMenuItem(value: sort, child: Text(sort.label)),
              ],
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  border: Border.all(color: theme.colorScheme.secondary),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  children: [
                    Text(AppStrings.sortBy, style: theme.textTheme.bodyMedium),
                    SizedBox(width: 8.w),
                    const AppIcon(AppAssets.iconChevronDown, size: 14),
                  ],
                ),
              ),
            ),
          ],
        ),
        for (final MapEntry(:key, :value) in sections.entries)
          if (value.isNotEmpty) ...[
            SizedBox(height: 16.h),
            Text(
              key,
              style: theme.textTheme.titleMedium?.copyWith(color: heading),
            ),
            SizedBox(height: 10.h),
            for (final booking in value)
              BookingCard(
                booking: booking,
                onOpen: () => widget.onOpen(booking.id),
              ),
          ],
      ],
    );
  }
}
