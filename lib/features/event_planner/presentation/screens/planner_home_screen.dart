import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/planner_home_provider.dart';
import '../widgets/home_content.dart';
import '../widgets/home_header.dart';
import '../widgets/venue_search_bar.dart';

class PlannerHomeScreen extends ConsumerWidget {
  const PlannerHomeScreen({
    required this.userName,
    required this.userLocation,
    required this.onSearch,
    required this.onOpenVenue,
    this.onFilter,
    this.onExploreVenues,
    this.onOpenServices,
    this.onOpenServiceCategory,
    this.onNotifications,
    super.key,
  });

  final String userName;
  final String userLocation;
  final VoidCallback onSearch;
  final ValueChanged<String> onOpenVenue;

  // Without a handler these show "Coming soon".
  final VoidCallback? onFilter;
  final VoidCallback? onExploreVenues;
  final VoidCallback? onOpenServices;
  final ValueChanged<String>? onOpenServiceCategory;
  final VoidCallback? onNotifications;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(plannerHomeProvider);
    void comingSoon() => showComingSoon(context);

    return SafeArea(
      child: ListView(
        padding: EdgeInsets.all(20.r),
        children: [
          HomeHeader(
            name: userName,
            location: userLocation,
            onGoPro: comingSoon,
            onNotifications: onNotifications ?? comingSoon,
          ),
          SizedBox(height: 16.h),
          VenueSearchBar(
            onTap: onSearch,
            onMic: comingSoon,
            onFilter: onFilter ?? comingSoon,
          ),
          SizedBox(height: 12.h),
          home.when(
            data: (value) => HomeContent(
              home: value,
              onOpenVenue: onOpenVenue,
              onExploreVenues: onExploreVenues,
              onOpenServices: onOpenServices,
              onOpenServiceCategory: onOpenServiceCategory,
            ),
            error: (error, _) => FailureView(
              message: (error as Failure).message,
              onRetry: () => ref.invalidate(plannerHomeProvider),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
    );
  }
}
