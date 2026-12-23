import '../../../../core/utils/result.dart';
import '../repositories/checklist_repository.dart';

class DeleteCompletedTasks {
  const DeleteCompletedTasks(this._repository);

  final ChecklistRepository _repository;

  Future<Result<void>> call() => _repository.deleteCompleted();
}
