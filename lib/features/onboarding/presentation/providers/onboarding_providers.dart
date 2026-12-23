import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/datasources/onboarding_local_data_source.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../domain/entities/planner_profile.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../../domain/usecases/complete_onboarding.dart';
import '../../domain/usecases/get_saved_profile.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>(
  (ref) => OnboardingRepositoryImpl(
    OnboardingLocalDataSource(ref.watch(sharedPreferencesProvider)),
  ),
);

final completeOnboardingProvider = Provider(
  (ref) => CompleteOnboarding(ref.watch(onboardingRepositoryProvider)),
);

/// Invalidated after onboarding so the new profile is read again.
final savedProfileProvider = Provider<PlannerProfile?>(
  (ref) => GetSavedProfile(ref.watch(onboardingRepositoryProvider))(),
);
