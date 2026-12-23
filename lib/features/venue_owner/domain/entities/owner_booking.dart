enum OwnerBookingStatus { requested, inProgress, completed, declined }

/// A booking of one of the owner's venues, as made by an organizer.
class OwnerBooking {
  const OwnerBooking({
    required this.id,
    required this.title,
    required this.venueId,
    required this.venueName,
    required this.city,
    required this.date,
    required this.timeRange,
    required this.organizer,
    required this.guests,
    required this.eventType,
    required this.status,
    this.image,
    this.price,
    this.services = const [],
    this.decorations = const {},
  });

  final String id;
  final String title;
  final String venueId;
  final String venueName;
  final String city;

  /// Carries the start time.
  final DateTime date;
  final String timeRange;
  final String organizer;
  final int guests;
  final String eventType;
  final OwnerBookingStatus status;
  final String? image;

  /// Whole dollars. `null` until the owner sets it.
  final int? price;
  final List<String> services;
  final Map<String, String> decorations;
}
