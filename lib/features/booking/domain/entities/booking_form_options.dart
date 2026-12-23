import 'booking_venue.dart';
import 'decoration_category.dart';

/// Everything the booking form lets the planner choose from.
class BookingFormOptions {
  const BookingFormOptions({
    required this.venue,
    required this.eventTypes,
    required this.decorations,
    required this.services,
  });

  final BookingVenue venue;
  final List<String> eventTypes;
  final Map<DecorationCategory, List<String>> decorations;

  /// Extra services that can be added to a booking.
  final List<String> services;
}
