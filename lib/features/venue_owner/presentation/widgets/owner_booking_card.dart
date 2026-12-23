import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../domain/entities/owner_booking.dart';

/// A booking as a row. [trailing] is the status or the action it offers.
class OwnerBookingCard extends StatelessWidget {
  const OwnerBookingCard({
    required this.booking,
    required this.trailing,
    required this.onTap,
    super.key,
  });

  final OwnerBooking booking;
  final Widget trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Column(
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: AppImage(
                        booking.image ?? AppAssets.thumbHall,
                        width: 40.r,
                        height: 40.r,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            booking.title,
                            style: theme.textTheme.labelLarge,
                          ),
                          Text(
                            booking.venueName,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    const AppIcon(AppAssets.iconCalendarSmall, size: 14),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        '${Formatters.date(booking.date)}   '
                        '${Formatters.date(booking.date, pattern: 'h:mm a')}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    trailing,
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
