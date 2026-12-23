import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/venue_owner_controllers.dart';
import '../widgets/owner_venue_content.dart';

class OwnerVenueDetailsScreen extends ConsumerWidget {
  const OwnerVenueDetailsScreen({
    required this.venueId,
    required this.onBack,
    required this.onEdit,
    required this.onOpenBooking,
    required this.onAllBookings,
    this.bottomNavigationBar,
    super.key,
  });

  final String venueId;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final ValueChanged<String> onOpenBooking;
  final VoidCallback onAllBookings;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(ownedVenuesProvider),
        onRetry: () => ref.invalidate(ownedVenuesProvider),
        builder: (venues) {
          for (final venue in venues) {
            if (venue.id == venueId) {
              return OwnerVenueContent(
                venue: venue,
                onBack: onBack,
                onEdit: onEdit,
                onOpenBooking: onOpenBooking,
                onAllBookings: onAllBookings,
              );
            }
          }
          return Column(
            children: [
              AppPageBar(title: AppStrings.venueDetails, onBack: onBack),
              const Expanded(
                child: EmptyState(title: AppStrings.venueNotFound),
              ),
            ],
          );
        },
      ),
    );
  }
}
