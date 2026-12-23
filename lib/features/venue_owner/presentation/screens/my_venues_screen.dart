import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/venue_owner_controllers.dart';
import '../widgets/owned_venue_card.dart';

/// Root of the venue owner's Venue tab.
class MyVenuesScreen extends ConsumerStatefulWidget {
  const MyVenuesScreen({
    required this.onAddVenue,
    required this.onOpenVenue,
    this.onBack,
    super.key,
  });

  final VoidCallback onAddVenue;
  final ValueChanged<String> onOpenVenue;
  final VoidCallback? onBack;

  @override
  ConsumerState<MyVenuesScreen> createState() => _MyVenuesScreenState();
}

class _MyVenuesScreenState extends ConsumerState<MyVenuesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final addButton = AppButton(
      label: AppStrings.addVenue,
      icon: Icons.add,
      height: 48,
      onPressed: widget.onAddVenue,
    );

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.myVenues, onBack: widget.onBack),
      body: LoadableView(
        value: ref.watch(ownedVenuesProvider),
        onRetry: () => ref.invalidate(ownedVenuesProvider),
        builder: (venues) {
          final query = _query.trim().toLowerCase();
          final shown = [
            for (final venue in venues)
              if ('${venue.name} ${venue.location}'.toLowerCase().contains(
                query,
              ))
                venue,
          ];

          return ListView(
            padding: EdgeInsets.all(20.r),
            children: [
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: AppStrings.searchVenues,
                  suffixIcon: IconButton(
                    onPressed: () => showComingSoon(context),
                    tooltip: AppStrings.voiceSearch,
                    icon: AppIcon(
                      AppAssets.iconMic,
                      size: 18,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              if (shown.isEmpty)
                EmptyState(
                  icon: AppAssets.iconVenueType,
                  title: venues.isEmpty
                      ? AppStrings.noVenues
                      : AppStrings.noVenueMatch,
                ),
              for (final venue in shown)
                OwnedVenueCard(
                  venue: venue,
                  onViewDetails: () => widget.onOpenVenue(venue.id),
                ),
              addButton,
            ],
          );
        },
      ),
    );
  }
}
