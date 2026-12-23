import '../../domain/entities/venue_comparison.dart';
import 'venue_model.dart';

/// JSON form of [VenueComparison].
class VenueComparisonModel extends VenueComparison {
  const VenueComparisonModel({
    required super.venue,
    required super.pricing,
    required super.catering,
    required super.parking,
    required super.availability,
    required super.extraServices,
  });

  factory VenueComparisonModel.fromJson(Map<String, Object?> json) =>
      VenueComparisonModel(
        venue: VenueModel.fromJson(json['venue']! as Map<String, Object?>),
        pricing: json['pricing']! as String,
        catering: json['catering']! as String,
        parking: json['parking']! as String,
        availability: json['availability']! as String,
        extraServices: json['extraServices']! as String,
      );
}
