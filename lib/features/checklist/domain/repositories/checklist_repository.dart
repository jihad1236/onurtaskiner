import '../../../../core/utils/result.dart';
import '../entities/checklist_task.dart';
import '../entities/task_draft.dart';

abstract interface class ChecklistRepository {
  Future<Result<List<ChecklistTask>>> getTasks();

  Future<Result<void>> addTasks(String eventName, List<TaskDraft> drafts);

  Future<Result<void>> setDone(String taskId, {required bool isDone});

  Future<Result<void>> deleteCompleted();
}
