import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/team_member.dart';
import '../repositories/team_repository.dart';

class SaveTeamMember {
  const SaveTeamMember(this._repository);

  final TeamRepository _repository;

  Future<Result<void>> call(TeamMember member) async {
    final first = member.firstName.trim();
    final last = member.lastName.trim();
    final position = member.position.trim();
    if (first.isEmpty || last.isEmpty || position.isEmpty) {
      return const Err(UnexpectedFailure('Add a name and position.'));
    }
    return _repository.saveMember(
      TeamMember(
        id: member.id,
        venueId: member.venueId,
        firstName: first,
        lastName: last,
        email: member.email.trim(),
        phone: member.phone.trim(),
        position: position,
      ),
    );
  }
}
