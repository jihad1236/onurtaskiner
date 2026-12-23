import 'amenity.dart';

class Venue {
  const Venue({
    required this.id,
    required this.name,
    required this.city,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.capacity,
    this.description = '',
    this.amenities = const [],
    this.isVerified = false,
  });

  final String id;
  final String name;
  final String city;
  final String image;
  final double rating;
  final int reviewCount;
  final int capacity;
  final String description;
  final List<Amenity> amenities;
  final bool isVerified;
}
