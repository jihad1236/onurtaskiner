import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/outline_pill_button.dart';
import '../../../../core/widgets/select_field.dart';
import '../models/task_view.dart';
import '../providers/task_view_provider.dart';
import '../providers/tasks_controller.dart';
import 'task_tile.dart';

/// Filters, the tasks and the button for one more.
class TaskList extends ConsumerWidget {
  const TaskList({required this.onAddTask, super.key});

  final VoidCallback onAddTask;

  Future<void> _setDone(
    BuildContext context,
    WidgetRef ref,
    String taskId, {
    required bool isDone,
  }) async {
    final failure = await ref
        .read(tasksProvider.notifier)
        .setDone(taskId, isDone: isDone);
    if (failure == null || !context.mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(failure.message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(taskViewProvider);
    final tasks = ref.watch(visibleTasksProvider);
    final notifier = ref.read(taskViewProvider.notifier);

    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        Row(
          children: [
            Expanded(
              child: SelectField<TaskFilter>(
                value: view.filter,
                options: TaskFilter.values,
                labelOf: (filter) => filter.label,
                onChanged: notifier.filterBy,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: SelectField<TaskSort>(
                value: view.sort,
                options: TaskSort.values,
                labelOf: (sort) => sort.label,
                onChanged: notifier.sortBy,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        if (tasks.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 24.h),
            child: const Center(child: Text(AppStrings.taskNoMatch)),
          ),
        for (final task in tasks)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: TaskTile(
              task: task,
              onChanged: (isDone) =>
                  _setDone(context, ref, task.id, isDone: isDone),
            ),
          ),
        SizedBox(height: 16.h),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinePillButton(
            label: AppStrings.taskAdd,
            onPressed: onAddTask,
          ),
        ),
      ],
    );
  }
}
