import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/search_overview.dart';
import 'event_tile.dart';
import 'recent_search_tile.dart';

/// Recent searches, then recently viewed venues matching [query].
class SearchResults extends StatelessWidget {
  const SearchResults({
    required this.overview,
    required this.query,
    required this.onClearRecent,
    required this.onOpenVenue,
    super.key,
  });

  final SearchOverview overview;
  final String query;
  final VoidCallback onClearRecent;
  final ValueChanged<String> onOpenVenue;

  @override
  Widget build(BuildContext context) {
    final needle = query.trim().toLowerCase();
    final matches = [
      for (final event in overview.recentlyViewed)
        if ('${event.title} ${event.subtitle} ${event.city}'
            .toLowerCase()
            .contains(needle))
          event,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (needle.isEmpty && overview.recentSearches.isNotEmpty) ...[
          SectionHeader(
            title: AppStrings.recentSearches,
            actionLabel: AppStrings.clearAll,
            onAction: onClearRecent,
          ),
          for (final search in overview.recentSearches) ...[
            RecentSearchTile(search: search),
            const Divider(height: 1),
          ],
          SizedBox(height: 20.h),
        ],
        const SectionHeader(title: AppStrings.recentlyViewed),
        SizedBox(height: 8.h),
        if (matches.isEmpty) const Text(AppStrings.nothingFound),
        for (final event in matches)
          Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: EventTile(
              event: event,
              onOpen: () => onOpenVenue(event.venueId),
            ),
          ),
      ],
    );
  }
}
