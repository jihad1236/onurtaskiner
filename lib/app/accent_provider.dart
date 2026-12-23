import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/onboarding/domain/entities/gender.dart';
import '../features/onboarding/presentation/providers/onboarding_providers.dart';
import '../features/settings/domain/entities/accent_color.dart';
import '../features/settings/presentation/providers/accent_color_provider.dart';

/// A picked colour wins. Otherwise the design gives women pink and everyone
/// else navy.
final accentProvider = Provider<AccentColor>((ref) {
  final chosen = ref.watch(chosenAccentProvider);
  if (chosen != null) return chosen;

  return switch (ref.watch(savedProfileProvider)?.gender) {
    Gender.female => AccentColor.pink,
    Gender.male || Gender.other || null => AccentColor.navy,
  };
});
