import '../../../../core/utils/result.dart';
import '../repositories/team_repository.dart';

class DeleteShift {
  const DeleteShift(this._repository);

  final TeamRepository _repository;

  Future<Result<void>> call(String shiftId) => _repository.deleteShift(shiftId);
}
