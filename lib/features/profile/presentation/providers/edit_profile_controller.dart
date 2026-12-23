import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/user_profile.dart';
import 'profile_providers.dart';

/// Whether the profile form is being saved, and why saving failed.
final editProfileProvider =
    AsyncNotifierProvider.autoDispose<EditProfileController, void>(
      EditProfileController.new,
    );

class EditProfileController extends AsyncNotifier<void> {
  @override
  void build() {}

  Future<bool> save(UserProfile profile) async {
    if (state.isLoading) return false;
    state = const AsyncLoading();

    final result = await ref.read(saveProfileProvider)(profile);
    if (!ref.mounted) return false;

    switch (result) {
      case Ok():
        state = const AsyncData(null);
        ref.invalidate(userProfileProvider);
        return true;
      case Err(:final failure):
        state = AsyncError(failure, StackTrace.current);
        return false;
    }
  }
}
