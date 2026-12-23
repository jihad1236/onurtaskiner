import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_strings.dart';
import '../features/chat/presentation/screens/chat_list_screen.dart';
import '../features/onboarding/presentation/providers/onboarding_providers.dart';
import '../features/shell/presentation/models/owner_tab.dart';
import '../features/shell/presentation/providers/owner_tab_provider.dart';
import '../features/shell/presentation/screens/owner_shell_screen.dart';
import '../features/team/presentation/screens/team_venues_screen.dart';
import '../features/venue_owner/domain/entities/owned_venue.dart';
import '../features/venue_owner/presentation/providers/venue_owner_controllers.dart';
import '../features/venue_owner/presentation/screens/my_venues_screen.dart';
import '../features/venue_owner/presentation/screens/overview_screen.dart';
import '../features/venue_owner/presentation/screens/owner_bookings_screen.dart';
import '../features/verification/presentation/providers/verification_providers.dart';
import 'router/app_routes.dart';

/// Fills the venue owner's tabs and connects them to navigation.
class OwnerHomePage extends ConsumerWidget {
  const OwnerHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(savedProfileProvider);
    void openBooking(String id) => context.push(AppRoutes.ownerBooking(id));
    void addVenue() => context.push(AppRoutes.ownerNewVenue);

    return OwnerShellScreen(
      screenFor: (tab) => switch (tab) {
        OwnerTab.overview => OverviewScreen(
          userName: profile?.name ?? AppStrings.guestName,
          isVerified: ref.watch(isVerifiedProvider).value ?? false,
          onProfile: () => context.push(AppRoutes.ownerProfile),
          onGoPro: () => context.push(AppRoutes.verify),
          onNotifications: () => context.push(AppRoutes.notifications),
          onAddPaymentDetails: () => context.push(AppRoutes.ownerAddCard),
          onAddVenue: addVenue,
          onAllBookings: () =>
              ref.read(ownerTabProvider.notifier).select(OwnerTab.booking),
          onOpenBooking: openBooking,
        ),
        OwnerTab.venue => MyVenuesScreen(
          onAddVenue: addVenue,
          onOpenVenue: (id) => context.push(AppRoutes.ownerVenue(id)),
        ),
        OwnerTab.booking => OwnerBookingsScreen(onOpenBooking: openBooking),
        OwnerTab.chat => ChatListScreen(
          onOpenThread: (id) => context.push(AppRoutes.chat(id)),
        ),
        OwnerTab.team => TeamVenuesScreen(
          venues: [
            for (final venue
                in ref.watch(ownedVenuesProvider).value ?? const <OwnedVenue>[])
              (
                id: venue.id,
                name: venue.name,
                location: venue.location,
                image: venue.coverImage,
              ),
          ],
          onManageShift: (id) => context.push(AppRoutes.team(id)),
        ),
      },
    );
  }
}
