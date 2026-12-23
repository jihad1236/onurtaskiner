import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/event_category.dart';
import '../../domain/entities/gender.dart';
import '../../domain/entities/planner_profile.dart';
import 'onboarding_providers.dart';
import 'profile_setup_state.dart';
import 'selected_role_provider.dart';

final profileSetupControllerProvider =
    NotifierProvider.autoDispose<ProfileSetupController, ProfileSetupState>(
      ProfileSetupController.new,
    );

class ProfileSetupController extends Notifier<ProfileSetupState> {
  @override
  ProfileSetupState build() => const ProfileSetupState();

  void selectGender(Gender gender) => state = state.copyWith(gender: gender);

  void setAvatar(String path) => state = state.copyWith(avatarPath: path);

  void togglePreference(EventCategory category) {
    final next = {...state.preferences};
    if (!next.remove(category)) next.add(category);
    state = state.copyWith(preferences: next);
  }

  Future<void> submit({required String name, required String location}) async {
    if (state.isSaving) return;
    state = state.copyWith(isSaving: true);

    final result = await ref.read(completeOnboardingProvider)(
      PlannerProfile(
        role: ref.read(selectedRoleProvider),
        name: name,
        gender: state.gender,
        location: location,
        preferences: state.preferences,
      ),
    );
    if (!ref.mounted) return;

    switch (result) {
      case Ok():
        ref.invalidate(savedProfileProvider);
        state = state.copyWith(isSaving: false, isSaved: true);
      case Err(:final failure):
        state = state.copyWith(isSaving: false, failure: failure);
    }
  }
}
