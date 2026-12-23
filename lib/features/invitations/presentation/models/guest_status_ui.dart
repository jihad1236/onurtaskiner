import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/guest_status.dart';

extension GuestStatusUi on GuestStatus {
  String get label => switch (this) {
    GuestStatus.accepted => AppStrings.accepted,
    GuestStatus.denied => AppStrings.denied,
    GuestStatus.pending => AppStrings.pendingGuest,
  };

  Color get color => switch (this) {
    GuestStatus.accepted => AppColors.success,
    GuestStatus.denied => AppColors.error,
    GuestStatus.pending => AppColors.secondary,
  };
}
