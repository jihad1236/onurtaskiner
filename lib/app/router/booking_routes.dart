import 'package:go_router/go_router.dart';

import '../../features/booking/presentation/screens/booking_details_screen.dart';
import '../../features/booking/presentation/screens/congratulations_screen.dart';
import '../../features/booking/presentation/screens/payment_screen.dart';
import '../../features/booking/presentation/screens/review_booking_screen.dart';
import '../../features/invitations/presentation/screens/edit_invitation_screen.dart';
import '../../features/invitations/presentation/screens/guest_list_screen.dart';
import '../../features/invitations/presentation/screens/invitation_card_screen.dart';
import '../tab_nav_bar.dart';
import 'app_routes.dart';
import 'back.dart';

/// Paths are relative to [AppRoutes.home]. An event's id is its booking's id.
final bookingRoutes = <RouteBase>[
  GoRoute(
    path: 'bookings/:id',
    builder: (context, state) {
      final id = state.pathParameters['id']!;
      return BookingDetailsScreen(
        bookingId: id,
        onBack: context.back,
        onInviteGuest: () => context.push(AppRoutes.invitation(id)),
        onCompare: () => context.push(AppRoutes.compare),
        onGuestList: () => context.push(AppRoutes.guests(id)),
        onProceedToPayment: () => context.push(AppRoutes.payBooking(id)),
        bottomNavigationBar: const TabNavBar(),
      );
    },
    routes: [
      GoRoute(
        path: 'review',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ReviewBookingScreen(
            bookingId: id,
            onBack: context.back,
            onProceedToPayment: () => context.push(AppRoutes.payBooking(id)),
            onInviteGuest: () => context.push(AppRoutes.invitation(id)),
            onCompare: () => context.push(AppRoutes.compare),
            bottomNavigationBar: const TabNavBar(),
          );
        },
      ),
      GoRoute(
        path: 'pay',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PaymentScreen(
            bookingId: id,
            onBack: context.back,
            onPaid: () => context.pushReplacement(AppRoutes.bookingDone(id)),
            bottomNavigationBar: const TabNavBar(),
          );
        },
      ),
      GoRoute(
        path: 'done',
        builder: (context, state) => CongratulationsScreen(
          onViewDetails: () =>
              context.go(AppRoutes.booking(state.pathParameters['id']!)),
          bottomNavigationBar: const TabNavBar(),
        ),
      ),
      GoRoute(
        path: 'invitation',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return InvitationCardScreen(
            eventId: id,
            onBack: context.back,
            onEdit: () => context.push(AppRoutes.editInvitation(id)),
            bottomNavigationBar: const TabNavBar(),
          );
        },
        routes: [
          GoRoute(
            path: 'edit',
            builder: (context, state) => EditInvitationScreen(
              eventId: state.pathParameters['id']!,
              onBack: context.back,
              onSaved: context.back,
              bottomNavigationBar: const TabNavBar(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: 'guests',
        builder: (context, state) => GuestListScreen(
          eventId: state.pathParameters['id']!,
          onBack: context.back,
          bottomNavigationBar: const TabNavBar(),
        ),
      ),
    ],
  ),
];
