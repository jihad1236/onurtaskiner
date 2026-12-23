import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/result.dart';
import '../../core/utils/show_failure.dart';
import '../../features/booking/presentation/screens/payment_screen.dart';
import '../../features/onboarding/presentation/providers/onboarding_providers.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/providers/theme_mode_provider.dart';
import '../../features/shell/presentation/models/owner_tab.dart';
import '../../features/shell/presentation/providers/owner_tab_provider.dart';
import '../../features/team/presentation/screens/member_form_screen.dart';
import '../../features/team/presentation/screens/shift_form_screen.dart';
import '../../features/team/presentation/screens/team_screen.dart';
import '../../features/venue_owner/presentation/screens/add_card_screen.dart';
import '../../features/venue_owner/presentation/screens/owner_booking_details_screen.dart';
import '../../features/venue_owner/presentation/screens/owner_venue_details_screen.dart';
import '../../features/venue_owner/presentation/screens/venue_form_screen.dart';
import '../../features/verification/presentation/providers/verification_providers.dart';
import '../../features/verification/presentation/screens/get_verified_screen.dart';
import '../../features/verification/presentation/screens/verification_form_screen.dart';
import '../../features/verification/presentation/screens/verification_thanks_screen.dart';
import '../../features/verification/presentation/screens/verified_screen.dart';
import '../logout.dart';
import '../tab_nav_bar.dart';
import 'app_routes.dart';
import 'back.dart';

/// The venue owner's screens. Paths are relative to [AppRoutes.home].
List<RouteBase> ownerRoutes(Ref ref) {
  void selectTab(BuildContext context, OwnerTab tab) {
    ref.read(ownerTabProvider.notifier).select(tab);
    context.go(AppRoutes.home);
  }

  return [
    GoRoute(
      path: 'owner/setup',
      builder: (context, state) => VenueFormScreen(
        onBack: () => context.back(AppRoutes.home),
        onSaved: () => context.go(AppRoutes.home),
        onSkip: () => context.go(AppRoutes.home),
      ),
    ),
    GoRoute(
      path: 'owner/profile',
      builder: (context, state) => Consumer(
        builder: (context, ref, _) => ProfileScreen(
          onBack: context.back,
          isDarkMode: Theme.of(context).brightness == Brightness.dark,
          onDarkModeChanged: (dark) => ref
              .read(themeModeProvider.notifier)
              .setMode(dark ? ThemeMode.dark : ThemeMode.light),
          onEditProfile: () => context.push(AppRoutes.editProfile),
          onPaymentHistory: () => context.push(AppRoutes.paymentHistory),
          onNotifications: () => context.push(AppRoutes.notifications),
          onSwitchRole: () => context.go(AppRoutes.roleSelection),
          onColour: () => context.push(AppRoutes.colour),
          onLogout: () => logout(context, ref),
        ),
      ),
    ),
    GoRoute(
      path: 'owner/payment-details',
      builder: (context, state) => AddCardScreen(
        onBack: context.back,
        onAdded: context.back,
        bottomNavigationBar: const TabNavBar(),
      ),
    ),
    GoRoute(
      path: 'owner/venues/new',
      builder: (context, state) => VenueFormScreen(
        onBack: context.back,
        onSaved: context.back,
        bottomNavigationBar: const TabNavBar(),
      ),
    ),
    GoRoute(
      path: 'owner/venues/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return OwnerVenueDetailsScreen(
          venueId: id,
          onBack: context.back,
          onEdit: () => context.push(AppRoutes.ownerEditVenue(id)),
          onOpenBooking: (booking) =>
              context.push(AppRoutes.ownerBooking(booking)),
          onAllBookings: () => selectTab(context, OwnerTab.booking),
          bottomNavigationBar: const TabNavBar(),
        );
      },
      routes: [
        GoRoute(
          path: 'edit',
          builder: (context, state) => VenueFormScreen(
            venueId: state.pathParameters['id'],
            onBack: context.back,
            onSaved: context.back,
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: 'owner/bookings/:id',
      builder: (context, state) => OwnerBookingDetailsScreen(
        bookingId: state.pathParameters['id']!,
        onBack: context.back,
        onMessage: () => selectTab(context, OwnerTab.chat),
        bottomNavigationBar: const TabNavBar(),
      ),
    ),
    GoRoute(
      path: 'owner/team/:venueId',
      builder: (context, state) {
        final venueId = state.pathParameters['venueId']!;
        return TeamScreen(
          venueId: venueId,
          onBack: context.back,
          onAddShift: (date) =>
              context.push(AppRoutes.newShift(venueId), extra: date),
          onEditShift: (id) => context.push(AppRoutes.shift(venueId, id)),
          onAddMember: () => context.push(AppRoutes.newMember(venueId)),
          onEditMember: (id) => context.push(AppRoutes.member(venueId, id)),
          bottomNavigationBar: const TabNavBar(),
        );
      },
      // The fixed paths come first, so "new" is not read as an id.
      routes: [
        GoRoute(
          path: 'shifts/new',
          builder: (context, state) => ShiftFormScreen(
            venueId: state.pathParameters['venueId']!,
            date: state.extra is DateTime ? state.extra! as DateTime : null,
            onDone: context.back,
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
        GoRoute(
          path: 'shifts/:shiftId',
          builder: (context, state) => ShiftFormScreen(
            venueId: state.pathParameters['venueId']!,
            shiftId: state.pathParameters['shiftId'],
            onDone: context.back,
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
        GoRoute(
          path: 'members/new',
          builder: (context, state) => MemberFormScreen(
            venueId: state.pathParameters['venueId']!,
            onDone: context.back,
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
        GoRoute(
          path: 'members/:memberId',
          builder: (context, state) => MemberFormScreen(
            venueId: state.pathParameters['venueId']!,
            memberId: state.pathParameters['memberId'],
            onDone: context.back,
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: 'owner/verify',
      builder: (context, state) => GetVerifiedScreen(
        onStart: () => context.push(AppRoutes.verifyForm),
        onLater: context.back,
      ),
      routes: [
        GoRoute(
          path: 'form',
          builder: (context, state) => VerificationFormScreen(
            initialName: ref.read(savedProfileProvider)?.name ?? '',
            onBack: context.back,
            onSubmitted: () => context.pushReplacement(AppRoutes.verifyThanks),
          ),
        ),
        GoRoute(
          path: 'thanks',
          builder: (context, state) => VerificationThanksScreen(
            onContinue: () => context.pushReplacement(AppRoutes.verifyPayment),
          ),
        ),
        GoRoute(
          path: 'payment',
          builder: (context, state) => PaymentScreen(
            bookingId: null,
            onBack: context.back,
            onPaid: () async {
              final result = await ref.read(activateVerificationProvider)();
              if (!context.mounted) return;
              ref.invalidate(isVerifiedProvider);
              switch (result) {
                case Ok():
                  context.pushReplacement(AppRoutes.verified);
                case Err(:final failure):
                  showFailure(context, failure);
              }
            },
          ),
        ),
        GoRoute(
          path: 'done',
          builder: (context, state) =>
              VerifiedScreen(onDone: () => context.go(AppRoutes.home)),
        ),
      ],
    ),
  ];
}
