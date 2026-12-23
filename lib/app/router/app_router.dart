import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/domain/entities/onboarding_role.dart';
import '../../features/onboarding/presentation/providers/onboarding_providers.dart';
import '../../features/onboarding/presentation/screens/get_started_screen.dart';
import '../../features/onboarding/presentation/screens/profile_setup_screen.dart';
import '../../features/onboarding/presentation/screens/role_selection_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../home_page.dart';
import 'app_routes.dart';
import 'auth_routes.dart';
import 'booking_routes.dart';
import 'owner_routes.dart';
import 'service_routes.dart';
import 'tab_routes.dart';
import 'venue_routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => SplashScreen(
          onFinished: () => context.go(
            ref.read(savedProfileProvider) == null
                ? AppRoutes.getStarted
                : AppRoutes.home,
          ),
        ),
      ),
      authRoute(ref),
      GoRoute(
        path: AppRoutes.getStarted,
        builder: (context, state) => GetStartedScreen(
          onGetStarted: () => context.go(AppRoutes.roleSelection),
        ),
        routes: [
          GoRoute(
            path: 'role',
            builder: (context, state) => RoleSelectionScreen(
              // A planner who is only switching role has already signed in.
              onContinue: () => ref.read(savedProfileProvider) == null
                  ? context.push(AppRoutes.login)
                  : context.go(AppRoutes.profileSetup),
            ),
            routes: [
              GoRoute(
                path: 'profile',
                builder: (context, state) => ProfileSetupScreen(
                  onCompleted: () => context.go(
                    ref.read(savedProfileProvider)?.role ==
                            OnboardingRole.venueOwner
                        ? AppRoutes.ownerSetup
                        : AppRoutes.home,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
        routes: [
          ...venueRoutes,
          ...bookingRoutes,
          ...serviceRoutes(ref),
          ...tabRoutes,
          ...ownerRoutes(ref),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
