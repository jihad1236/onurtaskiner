import '../../../../core/error/failure.dart';
import '../../../../core/logging/app_logger.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/planner_profile.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_data_source.dart';
import '../models/planner_profile_model.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  const OnboardingRepositoryImpl(this._local);

  final OnboardingLocalDataSource _local;

  @override
  PlannerProfile? savedProfile() {
    try {
      return _local.read();
    } catch (error, stackTrace) {
      // A damaged entry sends the user through onboarding again.
      AppLogger.error('Could not read the profile', error, stackTrace);
      return null;
    }
  }

  @override
  Future<Result<void>> saveProfile(PlannerProfile profile) async {
    try {
      await _local.write(PlannerProfileModel.fromEntity(profile));
      return const Ok(null);
    } catch (error, stackTrace) {
      AppLogger.error('Could not save the profile', error, stackTrace);
      return const Err(CacheFailure());
    }
  }
}
