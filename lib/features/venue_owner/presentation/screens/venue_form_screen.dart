import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../domain/entities/owned_venue.dart';
import '../providers/venue_owner_controllers.dart';
import '../widgets/venue_form.dart';

/// Sets up the first venue, adds another, or edits [venueId].
class VenueFormScreen extends ConsumerWidget {
  const VenueFormScreen({
    required this.onBack,
    required this.onSaved,
    this.venueId,
    this.onSkip,
    this.bottomNavigationBar,
    super.key,
  });

  final String? venueId;
  final VoidCallback onBack;
  final VoidCallback onSaved;

  /// Given only during setup.
  final VoidCallback? onSkip;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSetup = onSkip != null;

    Widget form([OwnedVenue? venue]) => VenueForm(
      venue: venue,
      title: isSetup ? AppStrings.venueSetup : AppStrings.venueDetails,
      submitLabel: isSetup
          ? AppStrings.saveAndContinue
          : AppStrings.saveChanges,
      onBack: onBack,
      onSkip: onSkip,
      onSubmit: (draft) async {
        final failure = await ref
            .read(ownedVenuesProvider.notifier)
            .save(draft);
        if (!context.mounted) return;
        failure == null ? onSaved() : showFailure(context, failure);
      },
    );

    return Scaffold(
      bottomNavigationBar: bottomNavigationBar,
      body: venueId == null
          ? form()
          : LoadableView(
              value: ref.watch(ownedVenuesProvider),
              onRetry: () => ref.invalidate(ownedVenuesProvider),
              builder: (venues) {
                for (final venue in venues) {
                  if (venue.id == venueId) return form(venue);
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
