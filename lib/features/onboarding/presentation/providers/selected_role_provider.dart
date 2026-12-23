import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/onboarding_role.dart';

final selectedRoleProvider =
    NotifierProvider<SelectedRoleNotifier, OnboardingRole>(
      SelectedRoleNotifier.new,
    );

class SelectedRoleNotifier extends Notifier<OnboardingRole> {
  @override
  OnboardingRole build() => OnboardingRole.eventPlanner;

  void select(OnboardingRole role) => state = role;
}
