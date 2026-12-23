import '../../domain/entities/task_draft.dart';

typedef Json = Map<String, Object?>;

abstract interface class ChecklistDataSource {
  Future<List<Json>> fetchTasks();

  Future<void> addTasks(String eventName, List<TaskDraft> drafts);

  Future<void> setDone(String taskId, {required bool isDone});

  Future<void> deleteCompleted();
}
