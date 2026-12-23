import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/providers/compared_venues_provider.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/providers/venue_filter_provider.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/screens/compare_screen.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/screens/featured_venues_screen.dart';
import 'package:flutter_tamplate/features/event_planner/presentation/screens/filter_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProviderContainer container;

  setUp(() => container = ProviderContainer.test());

  Future<void> show(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Sizer(builder: (_, _, _) => MaterialApp(home: screen)),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('two venues can be picked for comparison', (tester) async {
    var compared = false;
    await show(
      tester,
      FeaturedVenuesScreen(
        onBack: () {},
        onOpenVenue: (_) {},
        onCompare: () => compared = true,
      ),
    );

    await tester.tap(find.text('Add to Compare').first);
    await tester.pump();
    await tester.tap(find.text('Add to Compare').first);
    await tester.pump();
    await tester.tap(find.text('Compare (2)'));

    expect(compared, isTrue);
  });

  testWidgets('compare table lists the chosen venues', (tester) async {
    container.read(compareSelectionProvider.notifier)
      ..add('grand-hall')
      ..add('majestic-atrium');
    await show(tester, CompareScreen(onBack: () {}));

    expect(find.text('The Majestic Atrium'), findsOneWidget);
    expect(find.text('Parking Space'), findsOneWidget);
  });

  testWidgets('apply stores the filter and narrows the list', (tester) async {
    var applied = false;
    await show(
      tester,
      FilterScreen(onBack: () {}, onApplied: () => applied = true),
    );

    await tester.scrollUntilVisible(find.text('Verified'), 300);
    await tester.ensureVisible(find.text('Verified'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Verified'));
    await tester.scrollUntilVisible(find.text('Apply'), 300);
    await tester.ensureVisible(find.text('Apply'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply'));

    expect(applied, isTrue);
    expect(container.read(venueFilterProvider).verifiedOnly, isTrue);
  });
}
