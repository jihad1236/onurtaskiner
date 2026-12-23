import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/app/router/app_router.dart';
import 'package:flutter_tamplate/app/router/app_routes.dart';
import 'package:flutter_tamplate/core/providers/core_providers.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Walks the app by tapping, the way a planner would.
void main() {
  late GoRouter router;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> start(WidgetTester tester, String path) async {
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
    router = container.read(routerProvider)..go(path);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Sizer(
          builder: (_, _, _) => MaterialApp.router(routerConfig: router),
        ),
      ),
    );
    await settle(tester);
  }

  String location() =>
      router.routerDelegate.currentConfiguration.last.matchedLocation;

  Future<void> tap(WidgetTester tester, Finder finder) async {
    // Lazy lists build a target only once it is scrolled near.
    if (finder.evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        finder,
        250,
        scrollable: find.byType(Scrollable).first,
      );
    }
    await tester.ensureVisible(finder.first);
    await tester.pump();
    await tester.tap(finder.first);
    await settle(tester);
  }

  Future<void> tapText(WidgetTester tester, String text) =>
      tap(tester, find.text(text));

  Future<void> goBack(WidgetTester tester) =>
      tap(tester, find.byTooltip('Back'));

  testWidgets('onboarding: splash to home, skipping log in', (tester) async {
    await start(tester, AppRoutes.splash);
    await tester.pump(const Duration(seconds: 3));
    await settle(tester);
    expect(location(), AppRoutes.getStarted);

    await tapText(tester, 'Get Started');
    expect(location(), AppRoutes.roleSelection);
    await tapText(tester, 'Continue');
    expect(location(), AppRoutes.login);

    await tapText(tester, 'Sign Up');
    expect(location(), AppRoutes.signUp);
    await goBack(tester);
    await tapText(tester, 'Forgot password?');
    expect(location(), AppRoutes.forgotPassword);
    await goBack(tester);

    await tapText(tester, 'Skip for now');
    expect(location(), AppRoutes.profileSetup);
  });

  testWidgets('venue to booking, payment, invitation and guests', (
    tester,
  ) async {
    await start(tester, AppRoutes.home);
    await tapText(tester, 'View Details');
    expect(location(), startsWith('/home/venue/'));
    await tapText(tester, 'Book Now');
    expect(location(), endsWith('/book'));

    Finder field(String hint) => find.widgetWithText(TextField, hint);
    await tester.enterText(field('Event Name'), 'My Party');
    await tester.enterText(field('type event planner name'), 'Sam');
    await tester.pump();
    final guests = find.byType(TextField).at(2);
    await tester.ensureVisible(guests);
    await tester.enterText(guests, '50');
    await tester.pump();
    await tapText(tester, 'Continue');
    expect(location(), '/home/bookings/booking-1/review');

    await tapText(tester, 'Proceed to payment');
    expect(location(), '/home/bookings/booking-1/pay');
    await tapText(tester, 'Confirm & Pay');
    expect(location(), '/home/bookings/booking-1/done');
    await tapText(tester, 'Booking Details');
    expect(location(), '/home/bookings/booking-1');
    expect(find.text('Proceed to payment'), findsNothing);

    await tapText(tester, 'Invite Guest');
    expect(location(), endsWith('/invitation'));
    await goBack(tester);
    await tapText(tester, 'Guest List');
    expect(location(), endsWith('/guests'));
    await goBack(tester);
    expect(location(), '/home/bookings/booking-1');

    await goBack(tester);
    await tapText(tester, 'Booking');
    expect(find.text('My Party'), findsOneWidget);
  });

  testWidgets('home service to hiring a provider', (tester) async {
    await start(tester, AppRoutes.home);
    await tapText(tester, 'Videography');
    expect(location(), AppRoutes.providers('videography'));
    await tapText(tester, 'View Details');
    expect(location(), startsWith('/home/provider/videography-'));
    await tapText(tester, 'Hire');
    expect(location(), endsWith('/hire'));
  });

  testWidgets('every tab leads somewhere and back', (tester) async {
    await start(tester, AppRoutes.home);

    await tapText(tester, 'Checklist');
    await tapText(tester, 'Add Task');
    expect(location(), AppRoutes.newChecklist);
    await goBack(tester);

    await tapText(tester, 'Chat');
    await tapText(tester, 'Floyd Miles');
    expect(location(), startsWith('/home/chat/'));
    await goBack(tester);

    await tapText(tester, 'Profile');
    await tapText(tester, 'Edit Profile');
    expect(location(), AppRoutes.editProfile);
    await goBack(tester);
    await tapText(tester, 'Payment History');
    expect(location(), AppRoutes.paymentHistory);
    await goBack(tester);
    await tapText(tester, 'Switch Role');
    expect(location(), AppRoutes.roleSelection);
  });

  testWidgets('search, filter and compare', (tester) async {
    await start(tester, AppRoutes.home);
    await tapText(tester, 'Explore All');
    expect(location(), AppRoutes.venues);
    await tap(tester, find.text('Add to Compare').at(0));
    await tap(tester, find.text('Add to Compare').at(0));
    await tapText(tester, 'Compare (2)');
    expect(location(), AppRoutes.compare);
    await goBack(tester);
    await goBack(tester);

    // Home keeps its scroll position, so return to the top first.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await settle(tester);
    await tapText(tester, 'Search venues & services...');
    expect(location(), AppRoutes.search);
  });
}
