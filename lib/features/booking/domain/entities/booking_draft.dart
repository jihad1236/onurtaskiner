import 'decoration_category.dart';

/// A booking request before it is sent.
class BookingDraft {
  const BookingDraft({
    required this.venueId,
    required this.eventName,
    required this.plannerName,
    required this.date,
    required this.startMinutes,
    required this.endMinutes,
    required this.guests,
    required this.eventType,
    this.decorations = const {},
    this.services = const [],
  });

  final String venueId;
  final String eventName;
  final String plannerName;
  final DateTime date;

  /// Minutes after midnight.
  final int startMinutes;
  final int endMinutes;
  final int guests;
  final String eventType;
  final Map<DecorationCategory, String> decorations;
  final List<String> services;
}
