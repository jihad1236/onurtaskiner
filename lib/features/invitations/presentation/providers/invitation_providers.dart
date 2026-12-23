import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../data/datasources/sample_invitation_data_source.dart';
import '../../data/repositories/invitation_repository_impl.dart';
import '../../domain/entities/guest.dart';
import '../../domain/entities/invitation.dart';
import '../../domain/repositories/invitation_repository.dart';
import '../../domain/usecases/get_guests.dart';
import '../../domain/usecases/get_invitation.dart';
import '../../domain/usecases/save_invitation.dart';

final invitationRepositoryProvider = Provider<InvitationRepository>(
  (ref) => InvitationRepositoryImpl(SampleInvitationDataSource()),
);

final getInvitationProvider = Provider(
  (ref) => GetInvitation(ref.watch(invitationRepositoryProvider)),
);

final saveInvitationProvider = Provider(
  (ref) => SaveInvitation(ref.watch(invitationRepositoryProvider)),
);

final getGuestsProvider = Provider(
  (ref) => GetGuests(ref.watch(invitationRepositoryProvider)),
);

final invitationProvider = FutureProvider.autoDispose
    .family<Invitation, String>(
      (ref, eventId) async =>
          (await ref.watch(getInvitationProvider)(eventId)).orThrow,
    );

final guestsProvider = FutureProvider.autoDispose.family<List<Guest>, String>(
  (ref, eventId) async => (await ref.watch(getGuestsProvider)(eventId)).orThrow,
);
