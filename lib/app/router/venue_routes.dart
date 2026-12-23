import 'package:go_router/go_router.dart';

import '../../features/booking/presentation/screens/start_booking_screen.dart';
import '../../features/event_planner/presentation/screens/compare_screen.dart';
import '../../features/event_planner/presentation/screens/featured_venues_screen.dart';
import '../../features/event_planner/presentation/screens/filter_screen.dart';
import '../../features/event_planner/presentation/screens/search_screen.dart';
import '../../features/event_planner/presentation/screens/venue_details_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../tab_nav_bar.dart';
import 'app_routes.dart';
import 'back.dart';

/// Paths are relative to [AppRoutes.home].
final venueRoutes = <RouteBase>[
  GoRoute(
    path: 'search',
    builder: (context, state) => SearchScreen(
      onOpenVenue: (id) => context.push(AppRoutes.venue(id)),
      onFilter: () => context.push(AppRoutes.filter),
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'filter',
    builder: (context, state) => FilterScreen(
      onBack: context.back,
      onApplied: () => context.pushReplacement(AppRoutes.venues),
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'venues',
    builder: (context, state) => FeaturedVenuesScreen(
      onBack: context.back,
      onOpenVenue: (id) => context.push(AppRoutes.venue(id)),
      onCompare: () => context.push(AppRoutes.compare),
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'compare',
    builder: (context, state) => CompareScreen(
      onBack: context.back,
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'notifications',
    builder: (context, state) => NotificationsScreen(
      onBack: context.back,
      bottomNavigationBar: const TabNavBar(),
    ),
  ),
  GoRoute(
    path: 'venue/:id',
    builder: (context, state) => VenueDetailsScreen(
      venueId: state.pathParameters['id']!,
      onBack: context.back,
      onCompare: () => context.push(AppRoutes.compare),
      onBook: (id) => context.push(AppRoutes.bookVenue(id)),
      bottomNavigationBar: const TabNavBar(),
    ),
    routes: [
      GoRoute(
        path: 'book',
        builder: (context, state) => StartBookingScreen(
          venueId: state.pathParameters['id']!,
          onBack: context.back,
          onCompare: () => context.push(AppRoutes.compare),
          onCreated: (bookingId) =>
              context.pushReplacement(AppRoutes.reviewBooking(bookingId)),
          bottomNavigationBar: const TabNavBar(),
        ),
      ),
    ],
  ),
];
