import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';

/// Month grid that marks booked days and lets one day be picked.
class VenueCalendar extends StatefulWidget {
  const VenueCalendar({
    required this.selected,
    required this.booked,
    required this.onSelected,
    super.key,
  });

  final DateTime selected;

  /// Dates with no time of day.
  final Set<DateTime> booked;
  final ValueChanged<DateTime> onSelected;

  @override
  State<VenueCalendar> createState() => _VenueCalendarState();
}

class _VenueCalendarState extends State<VenueCalendar> {
  late DateTime _month = DateTime(widget.selected.year, widget.selected.month);

  void _move(int months) =>
      setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = MaterialLocalizations.of(context).narrowWeekdays;
    final days = DateUtils.getDaysInMonth(_month.year, _month.month);
    // Weeks start on Monday.
    final blanks = _month.weekday - 1;

    return Column(
      children: [
        Text(AppStrings.availability, style: theme.textTheme.labelLarge),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.outline),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => _move(-1),
                    tooltip: AppStrings.previousMonth,
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Text(
                      Formatters.date(_month, pattern: 'MMMM yyyy'),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: () => _move(1),
                    tooltip: AppStrings.nextMonth,
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
              GridView.count(
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                children: [
                  for (var i = 1; i <= 7; i++)
                    Center(
                      child: Text(
                        labels[i % 7],
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  for (var i = 0; i < blanks; i++) const SizedBox.shrink(),
                  for (var day = 1; day <= days; day++)
                    _Day(
                      date: DateTime(_month.year, _month.month, day),
                      selected: widget.selected,
                      booked: widget.booked,
                      onSelected: widget.onSelected,
                    ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        const Row(
          children: [
            _Legend(color: AppColors.info, label: AppStrings.bookedLegend),
            _Legend(color: AppColors.success, label: AppStrings.selectedLegend),
          ],
        ),
      ],
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.date,
    required this.selected,
    required this.booked,
    required this.onSelected,
  });

  final DateTime date;
  final DateTime selected;
  final Set<DateTime> booked;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final color = DateUtils.isSameDay(date, selected)
        ? AppColors.success
        : booked.contains(date)
        ? AppColors.info
        : null;

    return InkResponse(
      onTap: () => onSelected(date),
      child: Center(
        child: CircleAvatar(
          radius: 13.r,
          backgroundColor: color ?? AppColors.transparent,
          child: Text(
            '${date.day}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color == null ? null : AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w),
      child: Row(
        children: [
          Container(width: 10.r, height: 10.r, color: color),
          SizedBox(width: 6.w),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
