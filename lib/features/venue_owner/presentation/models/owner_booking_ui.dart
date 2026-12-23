import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/owner_booking.dart';

extension OwnerBookingStatusUi on OwnerBookingStatus {
  String get label => switch (this) {
    OwnerBookingStatus.requested => AppStrings.statusPending,
    OwnerBookingStatus.inProgress => AppStrings.statusConfirmed,
    OwnerBookingStatus.completed => AppStrings.statusCompleted,
    OwnerBookingStatus.declined => AppStrings.statusDeclined,
  };

  Color get color => switch (this) {
    OwnerBookingStatus.requested => AppColors.warning,
    OwnerBookingStatus.inProgress => AppColors.success,
    OwnerBookingStatus.completed => AppColors.info,
    OwnerBookingStatus.declined => AppColors.error,
  };
}
