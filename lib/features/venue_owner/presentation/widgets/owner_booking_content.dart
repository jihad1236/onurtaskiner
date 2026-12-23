import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/info_panel.dart';
import '../../../../core/widgets/outline_pill_button.dart';
import '../../domain/entities/owned_venue.dart';
import '../../domain/entities/owner_booking.dart';
import '../providers/venue_owner_controllers.dart';
import 'price_dialog.dart';
import 'status_chip.dart';

class OwnerBookingContent extends ConsumerStatefulWidget {
  const OwnerBookingContent({
    required this.booking,
    required this.onMessage,
    super.key,
  });

  final OwnerBooking booking;
  final VoidCallback onMessage;

  @override
  ConsumerState<OwnerBookingContent> createState() =>
      _OwnerBookingContentState();
}

class _OwnerBookingContentState extends ConsumerState<OwnerBookingContent> {
  bool _isBusy = false;

  Future<void> _setPrice() async {
    final price = await askPrice(context, current: widget.booking.price);
    if (price == null || !mounted) return;
    final failure = await ref
        .read(ownerBookingsProvider.notifier)
        .setPrice(widget.booking.id, price);
    if (mounted) showFailure(context, failure);
  }

  Future<void> _respond({required bool accept}) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);
    final failure = await ref
        .read(ownerBookingsProvider.notifier)
        .respond(widget.booking, accept: accept);
    if (!mounted) return;
    setState(() => _isBusy = false);
    showFailure(context, failure);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final booking = widget.booking;
    final venue = (ref.watch(ownedVenuesProvider).value ?? const <OwnedVenue>[])
        .where((venue) => venue.id == booking.venueId)
        .firstOrNull;
    final isRequest = booking.status == OwnerBookingStatus.requested;
    final price = switch (booking.price) {
      null => AppStrings.notSet,
      final value => Formatters.currency(value.toDouble()),
    };

    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: AppImage(
            venue?.coverImage ?? AppAssets.venueHall,
            width: double.infinity,
            height: 200.h,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(booking.venueName, style: theme.textTheme.titleLarge),
                  Text(booking.city, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            if (isRequest)
              OutlinePillButton(
                label: booking.price == null ? AppStrings.setPrice : price,
                icon: Icons.attach_money,
                onPressed: _setPrice,
              )
            else
              StatusChip(status: booking.status),
          ],
        ),
        SizedBox(height: 12.h),
        AppButton(
          label: AppStrings.messageLabel,
          height: 48,
          outlined: true,
          onPressed: widget.onMessage,
        ),
        SizedBox(height: 20.h),
        Text(booking.title, style: theme.textTheme.titleMedium),
        SizedBox(height: 8.h),
        InfoPanel(
          title: AppStrings.bookingLabel,
          rows: [
            (AppStrings.organizer, booking.organizer),
            (AppStrings.dateLabel, Formatters.date(booking.date)),
            (AppStrings.timeLabel, booking.timeRange),
            (AppStrings.guestLabel, '${booking.guests}'),
            (AppStrings.eventType, booking.eventType),
            (AppStrings.costLabel, price),
          ],
        ),
        if (booking.services.isNotEmpty) ...[
          SizedBox(height: 16.h),
          Text(
            AppStrings.additionalServices,
            style: theme.textTheme.titleMedium,
          ),
          Wrap(
            spacing: 8.w,
            children: [
              for (final service in booking.services)
                Chip(label: Text(service)),
            ],
          ),
        ],
        SizedBox(height: 16.h),
        Text(AppStrings.seatingArrangement, style: theme.textTheme.titleMedium),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: AppImage(
            venue?.planImage ?? AppAssets.decorationPlan,
            width: double.infinity,
            height: 220.h,
          ),
        ),
        if (booking.decorations.isNotEmpty) ...[
          SizedBox(height: 16.h),
          InfoPanel(
            title: AppStrings.decoration,
            highlightValues: true,
            rows: [
              for (final entry in booking.decorations.entries)
                (entry.key, entry.value),
            ],
          ),
        ],
        if (isRequest) ...[
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: AppStrings.decline,
                  height: 48,
                  outlined: true,
                  onPressed: _isBusy ? null : () => _respond(accept: false),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: AppButton(
                  label: AppStrings.accept,
                  height: 48,
                  isLoading: _isBusy,
                  onPressed: () => _respond(accept: true),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
