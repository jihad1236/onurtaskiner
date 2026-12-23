import '../../../../core/utils/result.dart';
import '../entities/shift.dart';
import '../repositories/team_repository.dart';

class GetShifts {
  const GetShifts(this._repository);

  final TeamRepository _repository;

  Future<Result<List<Shift>>> call() => _repository.getShifts();
}
