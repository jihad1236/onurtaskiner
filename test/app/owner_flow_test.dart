import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/app/router/app_router.dart';
import 'package:flutter_tamplate/app/router/app_routes.dart';
import 'package:flutter_tamplate/core/constants/app_strings.dart';
import 'package:flutter_tamplate/core/providers/core_providers.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A venue owner's path from setup to an answered booking and a new team
/// member, in both themes.
void main() {
  for (final brightness in Brightness.values) {
    testWidgets('venue owner flow (${brightness.name})', (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({
        'onboarding_profile': jsonEncode({
          'role': 'venueOwner',
          'name': 'Dianne Russell',
        }),
      });
      final container = ProviderContainer.test(
        retry: (_, _) => null,
        overrides: [
          sharedPreferencesProvider.overrideWithValue(
            await SharedPreferences.getInstance(),
          ),
        ],
      );
      final router = container.read(routerProvider)..go(AppRoutes.ownerSetup);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Sizer(
            // The theme's sizes need Sizer to have run.
            builder: (_, _, _) => MaterialApp.router(
              routerConfig: router,
              theme: brightness == Brightness.dark
                  ? AppTheme.dark()
                  : AppTheme.light(),
            ),
          ),
        ),
      );
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
        expect(tester.takeException(), isNull);
      }

      Future<void> tap(Finder finder) async {
        // Focusing a field scrolls to it, and taps are ignored until it stops.
        await settle();
        await tester.ensureVisible(finder.first);
        await settle();
        await tester.tap(finder.first);
        await settle();
      }

      Future<void> fill(String label, String text) =>
          tester.enterText(find.widgetWithText(TextFormField, label), text);

      await settle();
      await fill(AppStrings.venueName, 'The Grand Hall');
      await fill(AppStrings.venueLocation, 'New York');
      await fill(AppStrings.numberOfGuests, '300');
      await tap(find.text(AppStrings.saveAndContinue));

      // Overview now has requests.
      expect(find.text('Dianne Russell'), findsOneWidget);
      expect(find.text(AppStrings.upcomingBookings), findsOneWidget);

      await tap(find.text(AppStrings.navVenue));
      await tap(find.text(AppStrings.viewDetails));
      expect(find.text(AppStrings.venueDetails), findsOneWidget);
      router.pop();
      await settle();

      await tap(find.text(AppStrings.navBooking));
      await tap(find.text('Corporate Event'));
      // Accept sits below the fold, and the list builds rows as they appear.
      await tester.dragUntilVisible(
        find.text(AppStrings.accept),
        find.byType(ListView).last,
        const Offset(0, -300),
      );
      await tap(find.text(AppStrings.accept));
      // An answered request no longer offers an answer.
      expect(find.text(AppStrings.decline), findsNothing);
      await tester.dragUntilVisible(
        find.text(AppStrings.statusConfirmed),
        find.byType(ListView).last,
        const Offset(0, 300),
      );
      router.pop();
      await settle();

      await tap(find.text(AppStrings.navTeam));
      await tap(find.text(AppStrings.manageShift));
      await tap(find.text(AppStrings.myTeamTab));
      await tap(find.byType(FloatingActionButton));
      await tap(find.text(AppStrings.addMemberManually));
      await fill(AppStrings.firstName, 'Kathryn');
      await fill(AppStrings.lastName, 'Murphy');
      await fill(AppStrings.email, 'kathryn@example.com');
      await fill(AppStrings.phoneNumber, '123456789');
      await fill(AppStrings.position, 'Manager');
      await tap(find.text(AppStrings.addTeamMember));
      expect(find.text('Kathryn Murphy'), findsOneWidget);

      await tap(find.text(AppStrings.scheduleTab));
      await tap(find.text(AppStrings.addShift));
      await tester.enterText(find.byType(TextField).first, 'Shift A');
      await tap(find.widgetWithText(ElevatedButton, AppStrings.createShift));
      expect(find.text('Shift A'), findsOneWidget);
    });
  }

  testWidgets('choosing Venue Owner leads to venue setup', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
      ],
    );
    final router = container.read(routerProvider)..go(AppRoutes.roleSelection);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Sizer(
          builder: (_, _, _) => MaterialApp.router(routerConfig: router),
        ),
      ),
    );
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 150));
      }
      expect(tester.takeException(), isNull);
    }

    Future<void> tap(String text) async {
      await settle();
      await tester.ensureVisible(find.text(text));
      await settle();
      await tester.tap(find.text(text));
      await settle();
    }

    await tap(AppStrings.roleVenueOwner);
    await tap(AppStrings.continueLabel);
    await tap(AppStrings.skipForNow);
    // Only planners are asked what events they like.
    expect(find.text(AppStrings.eventPreference), findsNothing);
    await tester.enterText(
      find.widgetWithText(TextFormField, AppStrings.name),
      'Dianne',
    );
    await tap(AppStrings.continueLabel);
    expect(find.text(AppStrings.venueSetup), findsOneWidget);

    await tap(AppStrings.skip);
    expect(find.text(AppStrings.addPaymentDetails), findsOneWidget);
  });
}
