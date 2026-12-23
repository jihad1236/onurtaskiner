import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/owner_booking.dart';
import '../models/owner_booking_ui.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({required this.status, super.key});

  final OwnerBookingStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        status.label,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: status.color),
      ),
    );
  }
}
