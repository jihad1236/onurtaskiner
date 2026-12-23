import '../../domain/entities/event_category.dart';
import '../../domain/entities/gender.dart';
import '../../domain/entities/onboarding_role.dart';
import '../../domain/entities/planner_profile.dart';

/// JSON form of [PlannerProfile].
class PlannerProfileModel extends PlannerProfile {
  const PlannerProfileModel({
    required super.role,
    required super.name,
    super.gender,
    super.location,
    super.preferences,
  });

  factory PlannerProfileModel.fromEntity(PlannerProfile profile) =>
      PlannerProfileModel(
        role: profile.role,
        name: profile.name,
        gender: profile.gender,
        location: profile.location,
        preferences: profile.preferences,
      );

  factory PlannerProfileModel.fromJson(Map<String, Object?> json) =>
      PlannerProfileModel(
        role: OnboardingRole.values.byName(json['role']! as String),
        name: json['name']! as String,
        gender: Gender.values.asNameMap()[json['gender']],
        location: json['location'] as String? ?? '',
        preferences: {
          for (final value in json['preferences'] as List<Object?>? ?? [])
            ?EventCategory.values.asNameMap()[value],
        },
      );

  Map<String, Object?> toJson() => {
    'role': role.name,
    'name': name,
    'gender': gender?.name,
    'location': location,
    'preferences': [for (final category in preferences) category.name],
  };
}
