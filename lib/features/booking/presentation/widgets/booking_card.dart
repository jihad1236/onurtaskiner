import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/booking.dart';
import '../models/booking_ui.dart';

class BookingCard extends StatelessWidget {
  const BookingCard({required this.booking, required this.onOpen, super.key});

  final Booking booking;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(booking.title, style: text.titleMedium),
                    SizedBox(height: 6.h),
                    Text(
                      '${AppStrings.venueLabel}: ${booking.venueName}, '
                      '${booking.city}',
                      style: text.bodyMedium,
                    ),
                    Text(
                      '${AppStrings.totalCost}: ${money(booking.totalCost)}',
                      style: text.bodyMedium,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    Formatters.date(booking.date, pattern: 'EEEE'),
                    style: text.bodyMedium,
                  ),
                  Text(
                    Formatters.date(booking.date, pattern: 'dd-MM-yyyy'),
                    style: text.bodyLarge,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: '${AppStrings.bookingStatus}: ',
                    children: [
                      TextSpan(
                        text: booking.status.label,
                        style: TextStyle(color: booking.status.color),
                      ),
                    ],
                  ),
                  style: text.bodyMedium,
                ),
              ),
              TextButton.icon(
                onPressed: onOpen,
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.secondary,
                  padding: EdgeInsets.zero,
                ),
                iconAlignment: IconAlignment.end,
                icon: const AppIcon(AppAssets.iconArrowForward, size: 16),
                label: const Text(AppStrings.bookingDetails),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
