import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/compared_venues_provider.dart';
import '../providers/filtered_venues_provider.dart';
import '../providers/venue_filter_provider.dart';
import '../widgets/venue_grid.dart';

class FeaturedVenuesScreen extends ConsumerWidget {
  const FeaturedVenuesScreen({
    required this.onBack,
    required this.onOpenVenue,
    required this.onCompare,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final ValueChanged<String> onOpenVenue;
  final VoidCallback onCompare;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venues = ref.watch(filteredVenuesProvider);
    final compared = ref.watch(compareSelectionProvider).length;

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.featuredVenues, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: Column(
        children: [
          Expanded(
            child: venues.when(
              data: (value) => value.isEmpty
                  ? EmptyState(
                      title: AppStrings.noVenuesMatch,
                      action: AppButton(
                        label: AppStrings.resetFilter,
                        onPressed: ref.read(venueFilterProvider.notifier).reset,
                      ),
                    )
                  : VenueGrid(venues: value, onOpenVenue: onOpenVenue),
              error: (error, _) => FailureView(
                message: (error as Failure).message,
                onRetry: () => ref.invalidate(filteredVenuesProvider),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
          if (compared >= 2)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: AppButton(
                label: '${AppStrings.compare} ($compared)',
                onPressed: onCompare,
              ),
            ),
        ],
      ),
    );
  }
}
