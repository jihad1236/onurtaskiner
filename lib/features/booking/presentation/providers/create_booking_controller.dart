import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/booking_details.dart';
import '../../domain/entities/booking_draft.dart';
import 'booking_providers.dart';
import 'booking_queries.dart';

/// Sends the booking form: idle (`null`), loading, created or failed.
final createBookingControllerProvider =
    AsyncNotifierProvider.autoDispose<CreateBookingController, BookingDetails?>(
      CreateBookingController.new,
    );

class CreateBookingController extends AsyncNotifier<BookingDetails?> {
  @override
  BookingDetails? build() => null;

  Future<void> submit(BookingDraft draft) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await ref.read(createBookingProvider)(draft);
    if (!ref.mounted) return;

    switch (result) {
      case Ok(:final value):
        ref.invalidate(bookingsProvider);
        state = AsyncData(value);
      case Err(:final failure):
        state = AsyncError(failure, StackTrace.current);
    }
  }
}
