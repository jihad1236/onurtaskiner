import '../entities/planner_profile.dart';
import '../repositories/onboarding_repository.dart';

class GetSavedProfile {
  const GetSavedProfile(this._repository);

  final OnboardingRepository _repository;

  PlannerProfile? call() => _repository.savedProfile();
}
