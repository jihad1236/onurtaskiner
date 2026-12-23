import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/responsive/sizer.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/services/data/datasources/sample_services_data_source.dart';
import 'package:flutter_tamplate/features/services/data/repositories/services_repository_impl.dart';
import 'package:flutter_tamplate/features/services/domain/entities/booking_request.dart';
import 'package:flutter_tamplate/features/services/domain/entities/provider_booking.dart';
import 'package:flutter_tamplate/features/services/presentation/providers/provider_booking_controller.dart';
import 'package:flutter_tamplate/features/services/presentation/providers/services_providers.dart';
import 'package:flutter_tamplate/features/services/presentation/screens/additional_services_screen.dart';
import 'package:flutter_tamplate/features/services/presentation/screens/booking_request_screen.dart';
import 'package:flutter_tamplate/features/services/presentation/screens/provider_booking_screen.dart';
import 'package:flutter_tamplate/features/services/presentation/screens/provider_profile_screen.dart';
import 'package:flutter_tamplate/features/services/presentation/screens/service_providers_screen.dart';
import 'package:flutter_test/flutter_test.dart';

BookingRequest request({int endHour = 16}) => BookingRequest(
  providerId: 'photography-ronald',
  eventName: 'A birthday party with a rather long name indeed',
  plannerName: 'John Doe Events',
  venue: 'The Garden Hall',
  location: 'New York',
  startsAt: DateTime(2027, 3, 15, 10),
  endsAt: DateTime(2027, 3, 15, endHour),
  guests: 100,
  eventType: 'Birthday',
);

void main() {
  test('a booking goes from requested to accepted to confirmed', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final sent = await container.read(sendBookingRequestProvider)(request());
    final id = (sent as Ok<ProviderBooking>).value.id;
    final provider = providerBookingProvider(id);
    container.listen(provider, (_, _) {});

    var booking = await container.read(provider.future);
    expect(booking.status, ProviderBookingStatus.requested);
    expect(booking.canPay, isFalse);

    booking = await container.refresh(provider.future);
    expect(booking.status, ProviderBookingStatus.accepted);
    expect(booking.deposit, 800);
    expect(booking.due, 7200);

    await container.read(provider.notifier).recordPayment();
    booking = container.read(provider).requireValue;
    expect(booking.status, ProviderBookingStatus.confirmed);
    expect(booking.paid, 800);
  });

  test('an end time before the start is refused', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final result = await container.read(sendBookingRequestProvider)(
      request(endHour: 9),
    );

    expect(result, isA<Err<ProviderBooking>>());
  });

  test('an unknown booking is a failure, not an exception', () async {
    final repository = ServicesRepositoryImpl(SampleServicesDataSource());

    expect(await repository.getBooking('nope'), isA<Err<ProviderBooking>>());
  });

  group('screens fit the design canvas', () {
    Future<void> show(
      WidgetTester tester,
      Widget screen, {
      ProviderContainer? container,
    }) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final app = Sizer(builder: (_, _, _) => MaterialApp(home: screen));
      await tester.pumpWidget(
        container == null
            ? ProviderScope(child: app)
            : UncontrolledProviderScope(container: container, child: app),
      );
      await tester.pumpAndSettle();
    }

    Future<void> scrollThrough(WidgetTester tester) async {
      for (var i = 0; i < 10; i++) {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
        await tester.pumpAndSettle();
      }
    }

    testWidgets('categories', (tester) async {
      String? opened;
      await show(
        tester,
        AdditionalServicesScreen(
          onBack: () {},
          onOpenCategory: (id) => opened = id,
        ),
      );
      await tester.tap(find.text('Photography'));
      expect(opened, 'photography');
    });

    testWidgets('providers can be searched', (tester) async {
      await show(
        tester,
        ServiceProvidersScreen(
          categoryId: 'photography',
          onBack: () {},
          onOpenProvider: (_) {},
        ),
      );
      expect(find.text('Photographers'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();

      expect(find.text('Nothing Found'), findsOneWidget);
    });

    testWidgets('profile works and reviews', (tester) async {
      await show(
        tester,
        ProviderProfileScreen(
          providerId: 'photography-ronald',
          onBack: () {},
          onMessage: (_) {},
          onHire: (_) {},
        ),
      );
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Reviews'));
      await tester.pumpAndSettle();
      expect(find.text('leave a review'), findsOneWidget);
      await scrollThrough(tester);
    });

    testWidgets('request form validates before sending', (tester) async {
      var sent = false;
      await show(
        tester,
        BookingRequestScreen(
          providerId: 'photography-ronald',
          onBack: () {},
          onMessage: (_) {},
          onRequestSent: (_) => sent = true,
        ),
      );
      await scrollThrough(tester);
      await tester.tap(find.text('Send Request'));
      await tester.pumpAndSettle();

      expect(find.text('This field is required.'), findsWidgets);
      expect(sent, isFalse);
    });

    testWidgets('booking in each state', (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final sent = await container.read(sendBookingRequestProvider)(request());
      final id = (sent as Ok<ProviderBooking>).value.id;

      await show(
        tester,
        ProviderBookingScreen(
          bookingId: id,
          onBack: () {},
          onPay: () async => true,
        ),
        container: container,
      );
      await scrollThrough(tester);
      expect(find.text('proceed to payment'), findsOneWidget);

      await container.refresh(providerBookingProvider(id).future);
      await tester.pumpAndSettle();
      await scrollThrough(tester);
      await tester.tap(find.text('proceed to payment'));
      await tester.pumpAndSettle();
      await scrollThrough(tester);

      expect(find.text('Booking Details'), findsOneWidget);
      expect(find.text('Next Payment'), findsOneWidget);
    });
  });
}
