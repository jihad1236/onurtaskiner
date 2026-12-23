import '../../../../core/utils/result.dart';
import '../entities/invitation.dart';
import '../repositories/invitation_repository.dart';

class GetInvitation {
  const GetInvitation(this._repository);

  final InvitationRepository _repository;

  Future<Result<Invitation>> call(String eventId) =>
      _repository.getInvitation(eventId);
}
