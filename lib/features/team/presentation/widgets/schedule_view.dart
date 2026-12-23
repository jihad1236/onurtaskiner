import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../domain/entities/shift.dart';
import '../providers/team_controllers.dart';
import 'week_strip.dart';

/// The shifts of one venue on the chosen day.
class ScheduleView extends ConsumerStatefulWidget {
  const ScheduleView({
    required this.venueId,
    required this.onAddShift,
    required this.onEditShift,
    super.key,
  });

  final String venueId;
  final ValueChanged<DateTime> onAddShift;
  final ValueChanged<String> onEditShift;

  @override
  ConsumerState<ScheduleView> createState() => _ScheduleViewState();
}

class _ScheduleViewState extends ConsumerState<ScheduleView> {
  DateTime _date = DateUtils.dateOnly(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return LoadableView(
      value: ref.watch(shiftsProvider),
      onRetry: () => ref.invalidate(shiftsProvider),
      builder: (shifts) {
        final today = [
          for (final shift in shifts)
            if (shift.venueId == widget.venueId && shift.dates.contains(_date))
              shift,
        ];

        return ListView(
          padding: EdgeInsets.all(20.r),
          children: [
            WeekStrip(
              initialDate: _date,
              selected: {_date},
              onTap: (date) => setState(() => _date = date),
            ),
            SizedBox(height: 20.h),
            if (today.isEmpty)
              const EmptyState(
                icon: AppAssets.iconCalendar,
                title: AppStrings.noShifts,
              ),
            for (final shift in today)
              _ShiftCard(
                shift: shift,
                onEdit: () => widget.onEditShift(shift.id),
              ),
            SizedBox(height: 12.h),
            AppButton(
              label: AppStrings.addShift,
              icon: Icons.add,
              height: 48,
              onPressed: () => widget.onAddShift(_date),
            ),
          ],
        );
      },
    );
  }
}

class _ShiftCard extends StatelessWidget {
  const _ShiftCard({required this.shift, required this.onEdit});

  final Shift shift;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = (shift.dates.toList()..sort())
        .map((date) => Formatters.date(date, pattern: 'EEE'))
        .toSet()
        .join('/');

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
        child: ListTile(
          onTap: onEdit,
          title: Text(shift.name, style: theme.textTheme.titleMedium),
          subtitle: Text(
            '$days\n${AppStrings.employees}: ${shift.memberIds.length}',
          ),
          isThreeLine: true,
          trailing: const AppIcon(AppAssets.iconEdit, size: 18),
        ),
      ),
    );
  }
}
