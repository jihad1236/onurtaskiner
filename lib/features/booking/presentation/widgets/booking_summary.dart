import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/info_panel.dart';
import '../../domain/entities/booking_details.dart';
import '../models/booking_ui.dart';

/// Title and the booking, decoration and price panels.
class BookingSummary extends StatelessWidget {
  const BookingSummary({required this.details, super.key});

  final BookingDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final booking = details.booking;
    final gap = SizedBox(height: 12.h);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          booking.title,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.secondary,
          ),
        ),
        gap,
        InfoPanel(
          title: AppStrings.yourBooking,
          rows: [
            (AppStrings.organizer, details.organizer),
            (AppStrings.dateLabel, formatDay(booking.date)),
            (
              AppStrings.timeLabel,
              '${formatTime(details.startMinutes)}'
                  ' - ${formatTime(details.endMinutes)}',
            ),
            (AppStrings.guestLabel, '${details.guests}'),
            (AppStrings.eventType, details.eventType),
            if (details.services.isNotEmpty)
              (AppStrings.additionalServices, details.services.join(', ')),
          ],
        ),
        if (details.decorations.isNotEmpty) ...[
          gap,
          InfoPanel(
            title: AppStrings.decoration,
            highlightValues: true,
            rows: [
              for (final MapEntry(:key, :value) in details.decorations.entries)
                (key.label, value),
            ],
          ),
        ],
        gap,
        InfoPanel(
          title: AppStrings.priceDetails,
          rows: [
            (AppStrings.totalCost, money(booking.totalCost)),
            if (details.paid > 0)
              (AppStrings.paidAmount, money(details.paid))
            else
              (AppStrings.payableAmount, '${money(details.deposit)} (10%)'),
            (AppStrings.dueAmount, money(details.due)),
          ],
        ),
      ],
    );
  }
}
