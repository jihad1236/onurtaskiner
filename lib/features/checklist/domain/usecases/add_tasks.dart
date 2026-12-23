import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/task_draft.dart';
import '../repositories/checklist_repository.dart';

class AddTasks {
  const AddTasks(this._repository);

  final ChecklistRepository _repository;

  Future<Result<void>> call(String eventName, List<TaskDraft> drafts) async {
    final name = eventName.trim();
    if (name.isEmpty || drafts.isEmpty) {
      return const Err(
        UnexpectedFailure('Add an event name and at least one task.'),
      );
    }
    return _repository.addTasks(name, drafts);
  }
}
