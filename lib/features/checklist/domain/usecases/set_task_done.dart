import '../../../../core/utils/result.dart';
import '../repositories/checklist_repository.dart';

class SetTaskDone {
  const SetTaskDone(this._repository);

  final ChecklistRepository _repository;

  Future<Result<void>> call(String taskId, {required bool isDone}) =>
      _repository.setDone(taskId, isDone: isDone);
}
