import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider ids marked with the heart. Kept for this run only.
final favouriteProvidersProvider =
    NotifierProvider<FavouriteProvidersNotifier, Set<String>>(
      FavouriteProvidersNotifier.new,
    );

class FavouriteProvidersNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  void toggle(String providerId) => state = state.contains(providerId)
      ? ({...state}..remove(providerId))
      : {...state, providerId};
}
