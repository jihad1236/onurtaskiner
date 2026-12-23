import '../../../../core/utils/result.dart';
import '../repositories/team_repository.dart';

class DeleteTeamMember {
  const DeleteTeamMember(this._repository);

  final TeamRepository _repository;

  Future<Result<void>> call(String memberId) =>
      _repository.deleteMember(memberId);
}
