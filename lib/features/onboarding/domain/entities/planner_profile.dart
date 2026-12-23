import 'event_category.dart';
import 'gender.dart';
import 'onboarding_role.dart';

/// What the user tells us during onboarding.
class PlannerProfile {
  const PlannerProfile({
    required this.role,
    required this.name,
    this.gender,
    this.location = '',
    this.preferences = const {},
  });

  final OnboardingRole role;
  final String name;
  final Gender? gender;
  final String location;
  final Set<EventCategory> preferences;
}
