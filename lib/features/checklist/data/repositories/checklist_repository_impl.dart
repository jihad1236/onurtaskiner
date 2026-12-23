import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/checklist_task.dart';
import '../../domain/entities/task_draft.dart';
import '../../domain/repositories/checklist_repository.dart';
import '../datasources/checklist_data_source.dart';
import '../models/checklist_task_model.dart';

class ChecklistRepositoryImpl implements ChecklistRepository {
  const ChecklistRepositoryImpl(this._source);

  final ChecklistDataSource _source;

  @override
  Future<Result<List<ChecklistTask>>> getTasks() =>
      guard('Load tasks', () async {
        final items = await _source.fetchTasks();
        return items.map(ChecklistTaskModel.fromJson).toList();
      });

  @override
  Future<Result<void>> addTasks(String eventName, List<TaskDraft> drafts) =>
      guard('Add tasks', () => _source.addTasks(eventName, drafts));

  @override
  Future<Result<void>> setDone(String taskId, {required bool isDone}) =>
      guard('Update task', () => _source.setDone(taskId, isDone: isDone));

  @override
  Future<Result<void>> deleteCompleted() =>
      guard('Delete tasks', _source.deleteCompleted);
}
