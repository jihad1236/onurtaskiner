import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/features/booking/presentation/screens/booking_details_screen.dart';
import 'package:flutter_tamplate/features/booking/presentation/screens/booking_list_screen.dart';
import 'package:flutter_tamplate/features/booking/presentation/screens/congratulations_screen.dart';
import 'package:flutter_tamplate/features/booking/presentation/screens/payment_screen.dart';
import 'package:flutter_tamplate/features/booking/presentation/screens/review_booking_screen.dart';
import 'package:flutter_tamplate/features/booking/presentation/screens/start_booking_screen.dart';
import 'package:flutter_tamplate/features/booking/presentation/widgets/no_payment_method.dart';
import 'package:flutter_test/flutter_test.dart';

/// Lays each screen out on the design's canvas to catch overflows.
void main() {
  Future<void> show(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: Sizer(builder: (_, _, _) => MaterialApp(home: screen)),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> scrollThrough(WidgetTester tester, Type scrollable) async {
    for (var i = 0; i < 8; i++) {
      await tester.drag(find.byType(scrollable).first, const Offset(0, -500));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('booking list', (tester) async {
    await show(
      tester,
      BookingListScreen(onAddBooking: () {}, onOpenBooking: (_) {}),
    );
    expect(find.text('Jhon’s Birthday'), findsOneWidget);
    expect(find.text('Add Booking'), findsOneWidget);
  });

  for (final isFreePlan in [false, true]) {
    testWidgets('start booking, free plan: $isFreePlan', (tester) async {
      await show(
        tester,
        StartBookingScreen(
          venueId: 'grand-hall',
          isFreePlan: isFreePlan,
          onBack: () {},
          onCreated: (_) {},
        ),
      );
      await scrollThrough(tester, SingleChildScrollView);
      expect(find.text('Cancel Booking'), findsOneWidget);
    });
  }

  testWidgets('review booking', (tester) async {
    await show(
      tester,
      ReviewBookingScreen(
        bookingId: 'summer-festival',
        onBack: () {},
        onProceedToPayment: () {},
        onInviteGuest: () {},
      ),
    );
    await scrollThrough(tester, ListView);
    expect(find.text('Proceed to payment'), findsOneWidget);
  });

  testWidgets('booking details', (tester) async {
    await show(
      tester,
      BookingDetailsScreen(
        bookingId: 'winter-gala',
        onBack: () {},
        onInviteGuest: () {},
        onGuestList: () {},
        onProceedToPayment: () {},
      ),
    );
    await scrollThrough(tester, ListView);
    expect(find.text('Guest List'), findsOneWidget);
    expect(find.text('Proceed to payment'), findsNothing);
  });

  testWidgets('payment', (tester) async {
    await show(
      tester,
      PaymentScreen(bookingId: 'summer-festival', onBack: () {}, onPaid: () {}),
    );
    expect(find.text('Confirm & Pay'), findsOneWidget);
  });

  testWidgets('no payment method and congratulations', (tester) async {
    await show(tester, const Scaffold(body: NoPaymentMethod()));
    expect(find.text('No Payment Method Found'), findsOneWidget);

    await show(tester, CongratulationsScreen(onViewDetails: () {}));
    expect(find.text('Booking Details'), findsOneWidget);
  });
}
