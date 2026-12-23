import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/planner_home.dart';
import 'event_tile.dart';
import 'next_event_card.dart';
import 'service_carousel.dart';
import 'venue_carousel.dart';

/// The home sections below the search bar.
class HomeContent extends StatelessWidget {
  const HomeContent({
    required this.home,
    required this.onOpenVenue,
    this.onExploreVenues,
    this.onOpenServices,
    this.onOpenServiceCategory,
    super.key,
  });

  final PlannerHome home;
  final ValueChanged<String> onOpenVenue;
  final VoidCallback? onExploreVenues;
  final VoidCallback? onOpenServices;
  final ValueChanged<String>? onOpenServiceCategory;

  @override
  Widget build(BuildContext context) {
    void comingSoon() => showComingSoon(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (home.nextEvent case final event?)
          NextEventCard(event: event, onOpen: () => onOpenVenue(event.venueId)),
        SizedBox(height: 24.h),
        SectionHeader(
          title: AppStrings.featuredVenues,
          actionLabel: AppStrings.exploreAll,
          actionIcon: AppAssets.iconArrowForward,
          onAction: onExploreVenues ?? comingSoon,
        ),
        VenueCarousel(venues: home.featured, onOpenVenue: onOpenVenue),
        SizedBox(height: 24.h),
        const SectionHeader(title: AppStrings.upcomingEvents),
        SizedBox(height: 8.h),
        for (final event in home.upcoming)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: EventTile(
              event: event,
              onOpen: () => onOpenVenue(event.venueId),
            ),
          ),
        SizedBox(height: 16.h),
        SectionHeader(
          title: AppStrings.venuesNearYou,
          actionLabel: AppStrings.exploreAll,
          actionIcon: AppAssets.iconArrowForward,
          onAction: onExploreVenues ?? comingSoon,
        ),
        VenueCarousel(venues: home.nearby, onOpenVenue: onOpenVenue),
        SizedBox(height: 24.h),
        SectionHeader(
          title: AppStrings.eventServices,
          actionLabel: AppStrings.exploreAll,
          actionIcon: AppAssets.iconArrowForward,
          onAction: onOpenServices ?? comingSoon,
        ),
        ServiceCarousel(
          services: home.services,
          onSelected: (service) => onOpenServiceCategory == null
              ? comingSoon()
              : onOpenServiceCategory!(service.id),
        ),
      ],
    );
  }
}
