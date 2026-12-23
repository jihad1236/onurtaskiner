import '../../../../core/error/failure.dart';
import '../../domain/entities/event_category.dart';
import '../../domain/entities/gender.dart';

class ProfileSetupState {
  const ProfileSetupState({
    this.gender,
    this.preferences = const {},
    this.avatarPath,
    this.isSaving = false,
    this.isSaved = false,
    this.failure,
  });

  final Gender? gender;
  final Set<EventCategory> preferences;

  /// Preview only: uploading needs an API.
  final String? avatarPath;
  final bool isSaving;
  final bool isSaved;
  final Failure? failure;

  ProfileSetupState copyWith({
    Gender? gender,
    Set<EventCategory>? preferences,
    String? avatarPath,
    bool? isSaving,
    bool? isSaved,
    Failure? failure,
  }) => ProfileSetupState(
    gender: gender ?? this.gender,
    preferences: preferences ?? this.preferences,
    avatarPath: avatarPath ?? this.avatarPath,
    isSaving: isSaving ?? this.isSaving,
    isSaved: isSaved ?? this.isSaved,
    // A failure is shown once, so it is not carried over.
    failure: failure,
  );
}
