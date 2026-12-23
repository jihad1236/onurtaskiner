import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/booking/data/datasources/sample_booking_data_source.dart';
import 'package:flutter_tamplate/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:flutter_tamplate/features/booking/domain/entities/booking.dart';
import 'package:flutter_tamplate/features/booking/domain/entities/booking_details.dart';
import 'package:flutter_tamplate/features/booking/domain/entities/booking_draft.dart';
import 'package:flutter_tamplate/features/booking/domain/entities/booking_status.dart';
import 'package:flutter_tamplate/features/booking/domain/entities/decoration_category.dart';
import 'package:flutter_tamplate/features/booking/domain/entities/payment_brand.dart';
import 'package:flutter_tamplate/features/booking/presentation/providers/booking_queries.dart';
import 'package:flutter_tamplate/features/booking/presentation/providers/create_booking_controller.dart';
import 'package:flutter_tamplate/features/booking/presentation/providers/payment_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final draft = BookingDraft(
    venueId: 'grand-hall',
    eventName: 'Launch',
    plannerName: 'Adam',
    date: DateTime(2027, 3, 1),
    startMinutes: 600,
    endMinutes: 960,
    guests: 80,
    eventType: 'Corporate',
    decorations: const {DecorationCategory.tableShape: 'Round'},
  );

  test('a new booking is listed as pending with its choices', () async {
    final repository = BookingRepositoryImpl(SampleBookingDataSource());

    final created = await repository.createBooking(draft);
    final details = (created as Ok<BookingDetails>).value;
    final bookings =
        (await repository.getBookings() as Ok<List<Booking>>).value;

    expect(details.booking.status, BookingStatus.pending);
    expect(details.decorations[DecorationCategory.tableShape], 'Round');
    expect(details.paid, 0);
    expect(bookings, hasLength(4));
  });

  test('an unknown booking is a failure, not a crash', () async {
    final repository = BookingRepositoryImpl(SampleBookingDataSource());

    expect(await repository.getDetails('nope'), isA<Err<Object?>>());
  });

  test('paying the deposit confirms the booking', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(createBookingControllerProvider, (_, _) {});
    container.listen(paymentControllerProvider, (_, _) {});

    await container
        .read(createBookingControllerProvider.notifier)
        .submit(draft);
    final id = container
        .read(createBookingControllerProvider)
        .value!
        .booking
        .id;
    await container
        .read(paymentControllerProvider.notifier)
        .pay(id, PaymentBrand.visa);
    final details = await container.read(bookingDetailsProvider(id).future);

    expect(container.read(paymentControllerProvider).value, isTrue);
    expect(details.booking.status, BookingStatus.confirmed);
    expect(details.paid, details.deposit);
    expect(details.due, details.booking.totalCost - details.deposit);
  });
}
