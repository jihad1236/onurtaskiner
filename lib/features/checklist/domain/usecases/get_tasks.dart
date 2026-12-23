import '../../../../core/utils/result.dart';
import '../entities/checklist_task.dart';
import '../repositories/checklist_repository.dart';

class GetTasks {
  const GetTasks(this._repository);

  final ChecklistRepository _repository;

  Future<Result<List<ChecklistTask>>> call() => _repository.getTasks();
}
