import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Venue ids marked with the heart. Kept for this run only.
final favouriteVenuesProvider =
    NotifierProvider<FavouriteVenuesNotifier, Set<String>>(
      FavouriteVenuesNotifier.new,
    );

class FavouriteVenuesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  void toggle(String venueId) => state = state.contains(venueId)
      ? ({...state}..remove(venueId))
      : {...state, venueId};
}
