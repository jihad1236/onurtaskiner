import '../../domain/entities/owned_venue.dart';

/// JSON form of [OwnedVenue].
class OwnedVenueModel extends OwnedVenue {
  const OwnedVenueModel({
    required super.id,
    required super.name,
    required super.location,
    required super.guests,
    super.coverImage,
    super.planImage,
    super.amenities,
    super.decorations,
    super.rating,
    super.reviewCount,
    super.bookedDates,
    super.datePrices,
  });

  factory OwnedVenueModel.fromJson(
    Map<String, Object?> json, {
    Set<DateTime> bookedDates = const {},
  }) => OwnedVenueModel(
    id: json['id']! as String,
    name: json['name']! as String,
    location: json['location']! as String,
    guests: json['guests']! as int,
    coverImage: json['coverImage'] as String?,
    planImage: json['planImage'] as String?,
    amenities: {...(json['amenities']! as List).cast<String>()},
    decorations: {
      for (final entry in (json['decorations']! as Map).entries)
        entry.key as String: {...(entry.value as List).cast<String>()},
    },
    rating: (json['rating']! as num).toDouble(),
    reviewCount: json['reviewCount']! as int,
    bookedDates: bookedDates,
    datePrices: {
      for (final entry in (json['datePrices']! as Map).entries)
        DateTime.parse(entry.key as String): entry.value as int,
    },
  );
}
