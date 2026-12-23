import 'booking.dart';
import 'booking_venue.dart';
import 'decoration_category.dart';

class BookingDetails {
  const BookingDetails({
    required this.booking,
    required this.venue,
    required this.organizer,
    required this.startMinutes,
    required this.endMinutes,
    required this.guests,
    required this.eventType,
    required this.decorations,
    required this.services,
    required this.paid,
  });

  static const _depositPercent = 10;

  final Booking booking;
  final BookingVenue venue;
  final String organizer;
  final int startMinutes;
  final int endMinutes;
  final int guests;
  final String eventType;
  final Map<DecorationCategory, String> decorations;
  final List<String> services;
  final int paid;

  /// What has to be paid now to hold the venue.
  int get deposit => booking.totalCost * _depositPercent ~/ 100;

  int get due => booking.totalCost - (paid > 0 ? paid : deposit);
}
