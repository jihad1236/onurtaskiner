import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/app/router/app_router.dart';
import 'package:flutter_tamplate/app/router/app_routes.dart';
import 'package:flutter_tamplate/core/providers/core_providers.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens every route through the real router, so none is left unwired.
void main() {
  final paths = [
    AppRoutes.login,
    AppRoutes.signUp,
    AppRoutes.forgotPassword,
    AppRoutes.getStarted,
    AppRoutes.roleSelection,
    AppRoutes.profileSetup,
    AppRoutes.home,
    AppRoutes.search,
    AppRoutes.filter,
    AppRoutes.venues,
    AppRoutes.compare,
    AppRoutes.notifications,
    AppRoutes.venue('grand-hall'),
    AppRoutes.bookVenue('grand-hall'),
    AppRoutes.services,
    AppRoutes.providers('photography'),
    AppRoutes.provider('photography-ronald'),
    AppRoutes.hireProvider('photography-ronald'),
    AppRoutes.providerPayment,
    // Bookings start empty, so these show their "not found" state.
    AppRoutes.booking('none'),
    AppRoutes.reviewBooking('none'),
    AppRoutes.payBooking('none'),
    AppRoutes.bookingDone('none'),
    AppRoutes.invitation('none'),
    AppRoutes.editInvitation('none'),
    AppRoutes.guests('none'),
    AppRoutes.providerBooking('none'),
    AppRoutes.newChecklist,
    AppRoutes.chat('birthday-group'),
    AppRoutes.chatMembers('birthday-group'),
    AppRoutes.editProfile,
    AppRoutes.paymentHistory,
    AppRoutes.colour,
    AppRoutes.ownerSetup,
    AppRoutes.ownerProfile,
    AppRoutes.ownerAddCard,
    AppRoutes.ownerNewVenue,
    // The owner starts with no venues, so these show their "not found" state.
    AppRoutes.ownerVenue('none'),
    AppRoutes.ownerEditVenue('none'),
    AppRoutes.ownerBooking('none'),
    AppRoutes.team('none'),
    AppRoutes.newShift('none'),
    AppRoutes.shift('none', 'none'),
    AppRoutes.newMember('none'),
    AppRoutes.member('none', 'none'),
    AppRoutes.verify,
    AppRoutes.verifyForm,
    AppRoutes.verifyThanks,
    AppRoutes.verifyPayment,
    AppRoutes.verified,
  ];

  for (final path in paths) {
    testWidgets('opens $path', (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test(
        // Matches `main`: failed providers are not retried on a timer.
        retry: (_, _) => null,
        overrides: [
          sharedPreferencesProvider.overrideWithValue(
            await SharedPreferences.getInstance(),
          ),
        ],
      );
      // Set before the first frame, so the splash timer never starts.
      final router = container.read(routerProvider)..go(path);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Sizer(
            builder: (_, _, _) => MaterialApp.router(routerConfig: router),
          ),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }

      expect(tester.takeException(), isNull);
      expect(router.routerDelegate.currentConfiguration.uri.path, path);
    });
  }
}
