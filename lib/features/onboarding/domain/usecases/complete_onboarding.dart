import '../../../../core/utils/result.dart';
import '../entities/planner_profile.dart';
import '../repositories/onboarding_repository.dart';

class CompleteOnboarding {
  const CompleteOnboarding(this._repository);

  final OnboardingRepository _repository;

  Future<Result<void>> call(PlannerProfile profile) => _repository.saveProfile(
    PlannerProfile(
      role: profile.role,
      name: profile.name.trim(),
      gender: profile.gender,
      location: profile.location.trim(),
      preferences: profile.preferences,
    ),
  );
}
