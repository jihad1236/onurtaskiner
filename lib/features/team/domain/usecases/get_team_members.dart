import '../../../../core/utils/result.dart';
import '../entities/team_member.dart';
import '../repositories/team_repository.dart';

class GetTeamMembers {
  const GetTeamMembers(this._repository);

  final TeamRepository _repository;

  Future<Result<List<TeamMember>>> call() => _repository.getMembers();
}
