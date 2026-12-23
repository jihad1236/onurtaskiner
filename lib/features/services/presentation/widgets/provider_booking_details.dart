import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/booking_timeline.dart';
import '../../../../core/widgets/info_panel.dart';
import '../../domain/entities/provider_booking.dart';
import 'provider_identity.dart';

/// Everything about a booking above its payment button.
class ProviderBookingDetails extends StatelessWidget {
  const ProviderBookingDetails({required this.booking, super.key});

  final ProviderBooking booking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final request = booking.request;
    final money = Formatters.currency;
    String time(DateTime value) =>
        TimeOfDay.fromDateTime(value).format(context);
    final isConfirmed =
        booking.status.index >= ProviderBookingStatus.confirmed.index;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProviderIdentity(provider: booking.provider),
        SizedBox(height: 12.h),
        Center(
          child: Chip(
            label: Text(money(booking.price)),
            labelStyle: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        BookingTimeline(reached: booking.status.index + 1),
        SizedBox(height: 20.h),
        Text(
          request.eventName,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),
        SizedBox(height: 12.h),
        InfoPanel(
          title: AppStrings.hireYourBooking,
          rows: [
            (AppStrings.hireOrganizer, request.plannerName),
            (AppStrings.hireVenue, request.venue),
            (AppStrings.location, request.location),
            (AppStrings.hireDate, Formatters.date(request.startsAt)),
            (
              AppStrings.hireTime,
              '${time(request.startsAt)} - ${time(request.endsAt)}',
            ),
            (AppStrings.hireGuest, '${request.guests}'),
            (AppStrings.hireEventType, request.eventType),
          ],
        ),
        if (booking.status != ProviderBookingStatus.requested) ...[
          SizedBox(height: 12.h),
          InfoPanel(
            title: AppStrings.hirePriceDetails,
            rows: [
              (AppStrings.hireTotalCost, money(booking.totalCost)),
              isConfirmed
                  ? (AppStrings.hirePaid, money(booking.paid))
                  : (AppStrings.hirePayable, money(booking.deposit)),
              (AppStrings.hireDue, money(booking.due)),
            ],
          ),
        ],
      ],
    );
  }
}
