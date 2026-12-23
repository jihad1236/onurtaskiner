import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/compared_venues_provider.dart';
import '../providers/favourite_venues_provider.dart';
import '../providers/venue_details_provider.dart';
import '../widgets/venue_cover.dart';
import '../widgets/venue_details_content.dart';

class VenueDetailsScreen extends ConsumerWidget {
  const VenueDetailsScreen({
    required this.venueId,
    required this.onBack,
    this.onCompare,
    this.onBook,
    this.bottomNavigationBar,
    super.key,
  });

  final String venueId;
  final VoidCallback onBack;

  /// Called after the venue has been added to the comparison.
  final VoidCallback? onCompare;
  final ValueChanged<String>? onBook;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(venueDetailsProvider(venueId));
    final isFavourite = ref.watch(favouriteVenuesProvider).contains(venueId);

    return Scaffold(
      // Errors and the loaded cover have their own back button.
      appBar: details.isLoading && !details.hasValue
          ? AppPageBar(title: '', onBack: onBack)
          : null,
      bottomNavigationBar: bottomNavigationBar,
      body: details.when(
        data: (value) => ListView(
          padding: EdgeInsets.zero,
          children: [
            VenueCover(
              image: value.venue.image,
              isFavourite: isFavourite,
              onBack: onBack,
              onFavourite: () =>
                  ref.read(favouriteVenuesProvider.notifier).toggle(venueId),
            ),
            VenueDetailsContent(
              details: value,
              onCompare: onCompare == null
                  ? null
                  : () {
                      ref.read(compareSelectionProvider.notifier).add(venueId);
                      onCompare!();
                    },
              onBook: onBook == null ? null : () => onBook!(venueId),
            ),
          ],
        ),
        error: (error, _) => SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: BackButton(onPressed: onBack),
              ),
              Expanded(
                child: FailureView(
                  message: (error as Failure).message,
                  onRetry: () => ref.invalidate(venueDetailsProvider(venueId)),
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
