import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/search_controller.dart';
import '../providers/search_query_provider.dart';
import '../widgets/search_results.dart';
import '../widgets/venue_search_bar.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({
    required this.onOpenVenue,
    this.onFilter,
    this.bottomNavigationBar,
    super.key,
  });

  final ValueChanged<String> onOpenVenue;
  final VoidCallback? onFilter;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(searchControllerProvider);
    final query = ref.watch(searchQueryProvider);
    void comingSoon() => showComingSoon(context);

    return Scaffold(
      bottomNavigationBar: bottomNavigationBar,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.r),
          children: [
            VenueSearchBar(
              onChanged: ref.read(searchQueryProvider.notifier).update,
              onMic: comingSoon,
              onFilter: onFilter ?? comingSoon,
            ),
            SizedBox(height: 12.h),
            overview.when(
              data: (value) => SearchResults(
                overview: value,
                query: query,
                onClearRecent: ref
                    .read(searchControllerProvider.notifier)
                    .clearRecent,
                onOpenVenue: onOpenVenue,
              ),
              error: (error, _) => FailureView(
                message: (error as Failure).message,
                onRetry: () => ref.invalidate(searchControllerProvider),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }
}
