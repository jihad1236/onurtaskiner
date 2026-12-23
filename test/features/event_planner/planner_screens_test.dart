import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/screens/planner_home_screen.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/screens/search_screen.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/screens/venue_details_screen.dart';
import 'package:flutter_test/flutter_test.dart';

/// Lays each screen out on the design's canvas to catch overflows.
void main() {
  Future<void> show(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: Sizer(
          builder: (_, _, _) => MaterialApp(home: Scaffold(body: screen)),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> scrollThrough(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.drag(find.byType(ListView).first, const Offset(0, -500));
      await tester.pump();
    }
  }

  testWidgets('home', (tester) async {
    await show(
      tester,
      PlannerHomeScreen(
        userName: 'Adam',
        userLocation: 'Savar',
        onSearch: () {},
        onOpenVenue: (_) {},
      ),
    );
    expect(find.text('Featured Venues'), findsOneWidget);
    await scrollThrough(tester);
    expect(find.text('Event Services'), findsOneWidget);
  });

  testWidgets('search filters recently viewed', (tester) async {
    await show(tester, SearchScreen(onOpenVenue: (_) {}));
    expect(find.text('Recent Searches'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();

    expect(find.text('Nothing Found'), findsOneWidget);
  });

  testWidgets('venue details', (tester) async {
    await show(
      tester,
      VenueDetailsScreen(venueId: 'grand-hall', onBack: () {}),
    );
    expect(find.text('Amenities'), findsOneWidget);
    await scrollThrough(tester);
    expect(find.text('Book Now'), findsOneWidget);
  });
}
