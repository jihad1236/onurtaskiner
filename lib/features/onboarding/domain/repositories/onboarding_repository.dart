import '../../../../core/utils/result.dart';
import '../entities/planner_profile.dart';

abstract interface class OnboardingRepository {
  /// `null` until onboarding has been completed.
  PlannerProfile? savedProfile();

  Future<Result<void>> saveProfile(PlannerProfile profile);
}
