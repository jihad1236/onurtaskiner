import '../../domain/entities/booking_form_options.dart';
import '../../domain/entities/decoration_category.dart';
import 'booking_venue_model.dart';

abstract final class BookingFormOptionsModel {
  static BookingFormOptions fromJson(Map<String, Object?> json) {
    final decorations = json['decorations']! as Map<String, Object?>;
    return BookingFormOptions(
      venue: BookingVenueModel.fromJson(json['venue']! as Map<String, Object?>),
      eventTypes: (json['eventTypes']! as List<Object?>).cast<String>(),
      decorations: {
        for (final entry in decorations.entries)
          DecorationCategory.values.byName(entry.key):
              (entry.value! as List<Object?>).cast<String>(),
      },
      services: (json['services']! as List<Object?>).cast<String>(),
    );
  }
}
