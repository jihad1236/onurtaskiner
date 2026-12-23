import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/checklist_task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({required this.task, required this.onChanged, super.key});

  final ChecklistTask task;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8.r),
      clipBehavior: Clip.antiAlias,
      child: CheckboxListTile(
        value: task.isDone,
        onChanged: (value) => onChanged(value ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: theme.colorScheme.secondary,
        title: Text(
          task.title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.isTinted
                ? theme.colorScheme.primary
                : null,
          ),
        ),
        subtitle: Text(
          '${task.eventName}\n${Formatters.date(task.dueAt)}',
          style: theme.textTheme.bodySmall,
        ),
      ),
    );
  }
}
