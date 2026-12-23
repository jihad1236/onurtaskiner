import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/guest.dart';
import '../../domain/entities/invitation.dart';
import '../../domain/repositories/invitation_repository.dart';
import '../datasources/invitation_data_source.dart';
import '../models/guest_model.dart';
import '../models/invitation_model.dart';

class InvitationRepositoryImpl implements InvitationRepository {
  const InvitationRepositoryImpl(this._source);

  final InvitationDataSource _source;

  @override
  Future<Result<Invitation>> getInvitation(String eventId) => guard(
    'Loading invitation',
    () async =>
        InvitationModel.fromJson(await _source.fetchInvitation(eventId)),
  );

  @override
  Future<Result<void>> saveInvitation(Invitation invitation) => guard(
    'Saving invitation',
    () => _source.saveInvitation(InvitationModel.toJson(invitation)),
  );

  @override
  Future<Result<List<Guest>>> getGuests(String eventId) => guard(
    'Loading guests',
    () async => [
      for (final json in await _source.fetchGuests(eventId))
        GuestModel.fromJson(json),
    ],
  );
}
