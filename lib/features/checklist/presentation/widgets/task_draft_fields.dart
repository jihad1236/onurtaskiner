import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/picker_field.dart';

/// Name, day and time of one new task. The parent keeps the values.
class TaskDraftFields extends StatelessWidget {
  const TaskDraftFields({
    required this.name,
    required this.dueAt,
    required this.onDueChanged,
    required this.onRemove,
    super.key,
  });

  final TextEditingController name;
  final DateTime dueAt;
  final ValueChanged<DateTime> onDueChanged;
  final VoidCallback onRemove;

  Future<void> _pickDate(BuildContext context) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final date = await showDatePicker(
      context: context,
      initialDate: dueAt,
      firstDate: today,
      lastDate: DateUtils.addDaysToDate(today, 730),
    );
    if (date == null) return;
    onDueChanged(
      DateTime(date.year, date.month, date.day, dueAt.hour, dueAt.minute),
    );
  }

  Future<void> _pickTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(dueAt),
    );
    if (time == null) return;
    onDueChanged(
      DateTime(dueAt.year, dueAt.month, dueAt.day, time.hour, time.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;
    final label = theme.textTheme.titleSmall?.copyWith(color: gold);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: AppTextField(
                label: AppStrings.taskName,
                hint: AppStrings.taskName,
                labelColor: gold,
                controller: name,
                validator: (value) => (value?.trim().isEmpty ?? true)
                    ? AppStrings.taskRequired
                    : null,
              ),
            ),
            IconButton(
              onPressed: onRemove,
              tooltip: AppStrings.taskRemove,
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Text(AppStrings.taskSetDate, style: label),
        SizedBox(height: 8.h),
        PickerField(
          icon: AppAssets.iconCalendar,
          caption: AppStrings.taskSelectDay,
          value: Formatters.date(dueAt),
          onTap: () => _pickDate(context),
        ),
        SizedBox(height: 16.h),
        Text(AppStrings.taskSetTime, style: label),
        SizedBox(height: 8.h),
        PickerField(
          icon: AppAssets.iconClock,
          caption: AppStrings.taskStartTime,
          value: TimeOfDay.fromDateTime(dueAt).format(context),
          onTap: () => _pickTime(context),
        ),
        SizedBox(height: 24.h),
      ],
    );
  }
}
