class BookingRequest {
  const BookingRequest({
    required this.providerId,
    required this.eventName,
    required this.plannerName,
    required this.venue,
    required this.location,
    required this.startsAt,
    required this.endsAt,
    required this.guests,
    required this.eventType,
  });

  final String providerId;
  final String eventName;
  final String plannerName;
  final String venue;
  final String location;
  final DateTime startsAt;
  final DateTime endsAt;
  final int guests;
  final String eventType;
}
