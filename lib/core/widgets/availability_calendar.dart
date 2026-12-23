import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../responsive/sizer.dart';
import '../theme/app_colors.dart';

/// Month calendar on which booked days cannot be picked.
class AvailabilityCalendar extends StatelessWidget {
  const AvailabilityCalendar({
    required this.firstDate,
    required this.lastDate,
    required this.selected,
    required this.onSelected,
    this.booked = const {},
    super.key,
  });

  final DateTime firstDate;
  final DateTime lastDate;
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  /// Dates with no time of day.
  final Set<DateTime> booked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(AppStrings.availability, style: theme.textTheme.labelLarge),
        SizedBox(height: 8.h),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.outline),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Theme(
            // Gold marks the chosen day throughout the design.
            data: theme.copyWith(
              colorScheme: theme.colorScheme.copyWith(
                primary: AppColors.secondary,
              ),
            ),
            child: CalendarDatePicker(
              initialDate: selected,
              firstDate: firstDate,
              lastDate: lastDate,
              selectableDayPredicate: (day) =>
                  !booked.contains(DateUtils.dateOnly(day)),
              onDateChanged: onSelected,
            ),
          ),
        ),
      ],
    );
  }
}
