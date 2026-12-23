import '../../domain/entities/booking_details.dart';
import '../../domain/entities/decoration_category.dart';
import 'booking_model.dart';
import 'booking_venue_model.dart';

abstract final class BookingDetailsModel {
  static BookingDetails fromJson(Map<String, Object?> json) {
    final decorations = json['decorations']! as Map<String, Object?>;
    return BookingDetails(
      booking: BookingModel.fromJson(json['booking']! as Map<String, Object?>),
      venue: BookingVenueModel.fromJson(json['venue']! as Map<String, Object?>),
      organizer: json['organizer']! as String,
      startMinutes: json['startMinutes']! as int,
      endMinutes: json['endMinutes']! as int,
      guests: json['guests']! as int,
      eventType: json['eventType']! as String,
      decorations: {
        for (final entry in decorations.entries)
          DecorationCategory.values.byName(entry.key): entry.value! as String,
      },
      services: (json['services']! as List<Object?>).cast<String>(),
      paid: json['paid']! as int,
    );
  }
}
