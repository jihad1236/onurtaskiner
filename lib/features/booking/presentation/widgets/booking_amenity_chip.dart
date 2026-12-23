import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../event_planner/domain/entities/amenity.dart';
import '../models/booking_ui.dart';

class BookingAmenityChip extends StatelessWidget {
  const BookingAmenityChip({required this.amenity, super.key});

  final Amenity amenity;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: AppColors.secondaryLight,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      avatar: AppIcon(
        amenity.bookingIcon,
        size: 16.r,
        color: Theme.of(context).colorScheme.secondary,
      ),
      label: Text(
        amenity.bookingLabel,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: AppColors.black),
      ),
    );
  }
}
