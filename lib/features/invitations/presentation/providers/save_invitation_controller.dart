import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/invitation.dart';
import 'invitation_providers.dart';

/// Saves the edited card. The value turns `true` once it is stored.
final saveInvitationControllerProvider =
    AsyncNotifierProvider.autoDispose<SaveInvitationController, bool>(
      SaveInvitationController.new,
    );

class SaveInvitationController extends AsyncNotifier<bool> {
  @override
  bool build() => false;

  Future<void> save(Invitation invitation) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await ref.read(saveInvitationProvider)(invitation);
    if (!ref.mounted) return;

    switch (result) {
      case Ok():
        ref.invalidate(invitationProvider(invitation.eventId));
        state = const AsyncData(true);
      case Err(:final failure):
        state = AsyncError(failure, StackTrace.current);
    }
  }
}
