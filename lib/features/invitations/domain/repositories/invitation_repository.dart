import '../../../../core/utils/result.dart';
import '../entities/guest.dart';
import '../entities/invitation.dart';

abstract interface class InvitationRepository {
  Future<Result<Invitation>> getInvitation(String eventId);

  Future<Result<void>> saveInvitation(Invitation invitation);

  Future<Result<List<Guest>>> getGuests(String eventId);
}
