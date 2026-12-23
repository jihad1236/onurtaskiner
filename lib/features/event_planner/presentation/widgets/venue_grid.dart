import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/venue.dart';
import '../providers/compared_venues_provider.dart';
import '../providers/favourite_venues_provider.dart';
import 'venue_grid_card.dart';

class VenueGrid extends ConsumerWidget {
  const VenueGrid({required this.venues, required this.onOpenVenue, super.key});

  final List<Venue> venues;
  final ValueChanged<String> onOpenVenue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favourites = ref.watch(favouriteVenuesProvider);
    final compared = ref.watch(compareSelectionProvider);

    return GridView.builder(
      padding: EdgeInsets.all(20.r),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        mainAxisExtent: 232.h,
      ),
      itemCount: venues.length,
      itemBuilder: (context, index) {
        final venue = venues[index];
        return VenueGridCard(
          venue: venue,
          isFavourite: favourites.contains(venue.id),
          isCompared: compared.contains(venue.id),
          onFavourite: () =>
              ref.read(favouriteVenuesProvider.notifier).toggle(venue.id),
          onCompare: () =>
              ref.read(compareSelectionProvider.notifier).toggle(venue.id),
          onOpen: () => onOpenVenue(venue.id),
        );
      },
    );
  }
}
