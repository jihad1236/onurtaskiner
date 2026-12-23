import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/checklist_task.dart';
import '../../domain/entities/task_draft.dart';
import 'checklist_providers.dart';

final tasksProvider =
    AsyncNotifierProvider<TasksController, List<ChecklistTask>>(
      TasksController.new,
    );

/// Each change returns why it failed, or `null`.
class TasksController extends AsyncNotifier<List<ChecklistTask>> {
  @override
  Future<List<ChecklistTask>> build() async =>
      (await ref.watch(getTasksProvider)()).orThrow;

  Future<Failure?> add(String eventName, List<TaskDraft> drafts) =>
      _apply(() => ref.read(addTasksProvider)(eventName, drafts));

  Future<Failure?> setDone(String taskId, {required bool isDone}) =>
      _apply(() => ref.read(setTaskDoneProvider)(taskId, isDone: isDone));

  Future<Failure?> deleteCompleted() =>
      _apply(() => ref.read(deleteCompletedTasksProvider)());

  Future<Failure?> _apply(Future<Result<void>> Function() change) async {
    final result = await change();
    if (!ref.mounted) return null;

    switch (result) {
      case Ok():
        ref.invalidateSelf();
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}
