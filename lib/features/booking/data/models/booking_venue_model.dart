import '../../../event_planner/domain/entities/amenity.dart';
import '../../domain/entities/booking_venue.dart';

abstract final class BookingVenueModel {
  static BookingVenue fromJson(Map<String, Object?> json) => BookingVenue(
    id: json['id']! as String,
    name: json['name']! as String,
    cover: json['cover']! as String,
    decorationPlan: json['decorationPlan']! as String,
    rating: (json['rating']! as num).toDouble(),
    reviewCount: json['reviewCount']! as int,
    amenities: [
      for (final name in json['amenities']! as List<Object?>)
        Amenity.values.byName(name! as String),
    ],
    pricePerDay: json['pricePerDay']! as int,
    bookedDates: {
      for (final date in json['bookedDates']! as List<Object?>)
        DateTime.parse(date! as String),
    },
  );
}
