import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/booking/presentation/screens/payment_screen.dart';
import '../../features/services/presentation/screens/additional_services_screen.dart';
import '../../features/services/presentation/screens/booking_request_screen.dart';
import '../../features/services/presentation/screens/provider_booking_screen.dart';
import '../../features/services/presentation/screens/provider_profile_screen.dart';
import '../../features/services/presentation/screens/service_providers_screen.dart';
import '../../features/shell/presentation/models/shell_tab.dart';
import '../../features/shell/presentation/providers/shell_tab_provider.dart';
import '../tab_nav_bar.dart';
import 'app_routes.dart';
import 'back.dart';

/// Paths are relative to [AppRoutes.home].
List<RouteBase> serviceRoutes(Ref ref) {
  void openChats(GoRouter router) {
    ref.read(shellTabProvider.notifier).select(ShellTab.chat);
    router.go(AppRoutes.home);
  }

  return [
    GoRoute(
      path: 'services',
      builder: (context, state) => AdditionalServicesScreen(
        onBack: context.back,
        onOpenCategory: (id) => context.push(AppRoutes.providers(id)),
        bottomNavigationBar: const TabNavBar(),
      ),
      routes: [
        GoRoute(
          path: ':categoryId',
          builder: (context, state) => ServiceProvidersScreen(
            categoryId: state.pathParameters['categoryId']!,
            onBack: context.back,
            onOpenProvider: (id) => context.push(AppRoutes.provider(id)),
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: 'provider/:id',
      builder: (context, state) => ProviderProfileScreen(
        providerId: state.pathParameters['id']!,
        onBack: context.back,
        onMessage: (_) => openChats(GoRouter.of(context)),
        onHire: (id) => context.push(AppRoutes.hireProvider(id)),
        bottomNavigationBar: const TabNavBar(),
      ),
      routes: [
        GoRoute(
          path: 'hire',
          builder: (context, state) => BookingRequestScreen(
            providerId: state.pathParameters['id']!,
            onBack: context.back,
            onMessage: (_) => openChats(GoRouter.of(context)),
            onRequestSent: (bookingId) =>
                context.pushReplacement(AppRoutes.providerBooking(bookingId)),
            bottomNavigationBar: const TabNavBar(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: 'provider-booking/:id',
      builder: (context, state) => ProviderBookingScreen(
        bookingId: state.pathParameters['id']!,
        onBack: context.back,
        onPay: () async =>
            await context.push<bool>(AppRoutes.providerPayment) ?? false,
        bottomNavigationBar: const TabNavBar(),
      ),
    ),
    GoRoute(
      path: 'provider-payment',
      builder: (context, state) => PaymentScreen(
        bookingId: null,
        onBack: context.back,
        onPaid: () => context.pop(true),
        bottomNavigationBar: const TabNavBar(),
      ),
    ),
  ];
}
