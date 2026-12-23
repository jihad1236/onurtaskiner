import '../../../../core/utils/result.dart';
import '../entities/guest.dart';
import '../repositories/invitation_repository.dart';

class GetGuests {
  const GetGuests(this._repository);

  final InvitationRepository _repository;

  Future<Result<List<Guest>>> call(String eventId) =>
      _repository.getGuests(eventId);
}
