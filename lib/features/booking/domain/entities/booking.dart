import 'booking_status.dart';

/// A row of the booking list.
class Booking {
  const Booking({
    required this.id,
    required this.title,
    required this.venueName,
    required this.city,
    required this.date,
    required this.totalCost,
    required this.status,
  });

  final String id;
  final String title;
  final String venueName;
  final String city;
  final DateTime date;

  /// Whole dollars.
  final int totalCost;
  final BookingStatus status;
}
