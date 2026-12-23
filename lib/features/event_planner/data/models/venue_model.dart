import '../../domain/entities/amenity.dart';
import '../../domain/entities/venue.dart';

/// JSON form of [Venue].
class VenueModel extends Venue {
  const VenueModel({
    required super.id,
    required super.name,
    required super.city,
    required super.image,
    required super.rating,
    required super.reviewCount,
    required super.capacity,
    super.description,
    super.amenities,
    super.isVerified,
  });

  factory VenueModel.fromJson(Map<String, Object?> json) => VenueModel(
    id: json['id']! as String,
    name: json['name']! as String,
    city: json['city']! as String,
    image: json['image']! as String,
    rating: (json['rating']! as num).toDouble(),
    reviewCount: json['reviewCount']! as int,
    capacity: json['capacity']! as int,
    description: json['description'] as String? ?? '',
    amenities: [
      for (final value in json['amenities'] as List<Object?>? ?? [])
        ?Amenity.values.asNameMap()[value],
    ],
    isVerified: json['isVerified'] as bool? ?? false,
  );
}
