import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/providers/core_providers.dart';
import 'package:flutter_tamplate/features/onboarding/domain/entities/event_category.dart';
import 'package:flutter_tamplate/features/onboarding/domain/entities/onboarding_role.dart';
import 'package:flutter_tamplate/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:flutter_tamplate/features/onboarding/presentation/providers/profile_setup_controller.dart';
import 'package:flutter_tamplate/features/onboarding/presentation/providers/selected_role_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ProviderContainer> container([
    Map<String, Object> stored = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(stored);
    final preferences = await SharedPreferences.getInstance();
    return ProviderContainer.test(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
  }

  test('there is no profile before onboarding', () async {
    final ref = await container();

    expect(ref.read(savedProfileProvider), isNull);
  });

  test('a damaged entry is treated as no profile', () async {
    final ref = await container({'onboarding_profile': 'not json'});

    expect(ref.read(savedProfileProvider), isNull);
  });

  test('submitting saves the trimmed profile', () async {
    final ref = await container();
    ref.listen(profileSetupControllerProvider, (_, _) {});
    final controller = ref.read(profileSetupControllerProvider.notifier);
    ref.read(selectedRoleProvider.notifier).select(OnboardingRole.venueOwner);
    controller.togglePreference(EventCategory.wedding);

    await controller.submit(name: '  Adam ', location: 'Savar');

    expect(ref.read(profileSetupControllerProvider).isSaved, isTrue);
    final saved = ref.read(savedProfileProvider)!;
    expect(saved.name, 'Adam');
    expect(saved.role, OnboardingRole.venueOwner);
    expect(saved.preferences, {EventCategory.wedding});
  });
}
