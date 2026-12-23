import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';

/// One week of days with arrows to move between weeks.
class WeekStrip extends StatefulWidget {
  const WeekStrip({
    required this.initialDate,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final DateTime initialDate;
  final Set<DateTime> selected;
  final ValueChanged<DateTime> onTap;

  @override
  State<WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends State<WeekStrip> {
  // Weeks start on Sunday. Days are built from parts, so a clock change
  // cannot shift them off midnight.
  late DateTime _start = DateTime(
    widget.initialDate.year,
    widget.initialDate.month,
    widget.initialDate.day - widget.initialDate.weekday % 7,
  );

  DateTime _day(int offset) =>
      DateTime(_start.year, _start.month, _start.day + offset);

  void _move(int weeks) => setState(() => _start = _day(weeks * 7));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () => _move(-1),
              tooltip: AppStrings.previousMonth,
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              Formatters.date(_day(3), pattern: 'MMMM'),
              style: theme.textTheme.titleMedium,
            ),
            IconButton(
              onPressed: () => _move(1),
              tooltip: AppStrings.nextMonth,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        Row(
          children: [
            for (var i = 0; i < 7; i++) Expanded(child: _tile(theme, _day(i))),
          ],
        ),
      ],
    );
  }

  Widget _tile(ThemeData theme, DateTime day) {
    final isSelected = widget.selected.contains(day);
    final color = isSelected ? theme.colorScheme.onPrimary : null;

    return Semantics(
      button: true,
      selected: isSelected,
      child: InkWell(
        onTap: () => widget.onTap(day),
        borderRadius: BorderRadius.circular(8.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : null,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            children: [
              Text(
                Formatters.date(day, pattern: 'EEE'),
                style: theme.textTheme.bodySmall?.copyWith(color: color),
              ),
              SizedBox(height: 8.h),
              Text(
                '${day.day}',
                style: theme.textTheme.labelLarge?.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
