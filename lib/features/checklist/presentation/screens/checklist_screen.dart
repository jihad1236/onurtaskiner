import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/failure_view.dart';
import '../../../../core/widgets/outline_pill_button.dart';
import '../providers/tasks_controller.dart';
import '../widgets/task_list.dart';

/// Root of the Checklist tab.
class ChecklistScreen extends ConsumerWidget {
  const ChecklistScreen({required this.onAddTask, super.key});

  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final hasDone = tasks.value?.any((task) => task.isDone) ?? false;

    return Scaffold(
      appBar: AppPageBar(
        title: AppStrings.taskChecklist,
        actions: [
          if (hasDone)
            PopupMenuButton<void>(
              itemBuilder: (context) => [
                PopupMenuItem(
                  onTap: ref.read(tasksProvider.notifier).deleteCompleted,
                  child: const Text(AppStrings.taskDeleteDone),
                ),
              ],
            ),
        ],
      ),
      body: tasks.when(
        skipLoadingOnReload: true,
        data: (value) => value.isEmpty
            ? EmptyState(
                title: AppStrings.nothingFound,
                message: AppStrings.taskNoneYet,
                action: OutlinePillButton(
                  label: AppStrings.taskAdd,
                  onPressed: onAddTask,
                ),
              )
            : TaskList(onAddTask: onAddTask),
        error: (error, _) => FailureView(
          message: error is Failure
              ? error.message
              : const UnexpectedFailure().message,
          onRetry: () => ref.invalidate(tasksProvider),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
