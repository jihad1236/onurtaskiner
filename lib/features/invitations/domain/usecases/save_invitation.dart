import '../../../../core/utils/result.dart';
import '../entities/invitation.dart';
import '../repositories/invitation_repository.dart';

class SaveInvitation {
  const SaveInvitation(this._repository);

  final InvitationRepository _repository;

  Future<Result<void>> call(Invitation invitation) =>
      _repository.saveInvitation(invitation);
}
