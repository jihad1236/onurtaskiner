import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/venue.dart';
import '../providers/compared_venues_provider.dart';
import '../providers/favourite_venues_provider.dart';
import 'venue_card.dart';

class VenueCarousel extends ConsumerWidget {
  const VenueCarousel({
    required this.venues,
    required this.onOpenVenue,
    super.key,
  });

  final List<Venue> venues;
  final ValueChanged<String> onOpenVenue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favourites = ref.watch(favouriteVenuesProvider);

    return SizedBox(
      height: 340.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: venues.length,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final venue = venues[index];
          return VenueCard(
            venue: venue,
            isFavourite: favourites.contains(venue.id),
            onFavourite: () =>
                ref.read(favouriteVenuesProvider.notifier).toggle(venue.id),
            onCompare: () {
              ref.read(compareSelectionProvider.notifier).add(venue.id);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text(AppStrings.addedToCompare)),
                );
            },
            onViewDetails: () => onOpenVenue(venue.id),
          );
        },
      ),
    );
  }
}
