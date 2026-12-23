import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/onboarding_role.dart';

extension RoleUi on OnboardingRole {
  String get label => switch (this) {
    OnboardingRole.eventPlanner => AppStrings.roleEventPlanner,
    OnboardingRole.venueOwner => AppStrings.roleVenueOwner,
    OnboardingRole.serviceProvider => AppStrings.roleServiceProvider,
  };

  String get icon => switch (this) {
    OnboardingRole.eventPlanner => AppAssets.iconRolePlanner,
    OnboardingRole.venueOwner => AppAssets.iconRoleVenue,
    OnboardingRole.serviceProvider => AppAssets.iconRoleProvider,
  };
}
