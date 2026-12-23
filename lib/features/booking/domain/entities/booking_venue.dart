import '../../../event_planner/domain/entities/amenity.dart';

/// What the booking screens show about the venue being booked.
class BookingVenue {
  const BookingVenue({
    required this.id,
    required this.name,
    required this.cover,
    required this.decorationPlan,
    required this.rating,
    required this.reviewCount,
    required this.amenities,
    required this.pricePerDay,
    required this.bookedDates,
  });

  final String id;
  final String name;
  final String cover;

  /// Floor plan showing the decoration layout.
  final String decorationPlan;
  final double rating;
  final int reviewCount;
  final List<Amenity> amenities;

  /// Whole dollars.
  final int pricePerDay;

  /// Dates with no time of day.
  final Set<DateTime> bookedDates;
}
