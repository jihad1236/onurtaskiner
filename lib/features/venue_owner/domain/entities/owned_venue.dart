/// A venue the signed-in owner lists.
class OwnedVenue {
  const OwnedVenue({
    required this.id,
    required this.name,
    required this.location,
    required this.guests,
    this.coverImage,
    this.planImage,
    this.amenities = const {},
    this.decorations = const {},
    this.rating = 0,
    this.reviewCount = 0,
    this.bookedDates = const {},
    this.datePrices = const {},
  });

  final String id;
  final String name;
  final String location;

  /// Most guests the venue holds.
  final int guests;

  /// Asset path, or a file path for a picture the owner picked.
  final String? coverImage;
  final String? planImage;
  final Set<String> amenities;

  /// Chosen options, keyed by category such as "Table Shape".
  final Map<String, Set<String>> decorations;
  final double rating;
  final int reviewCount;

  /// Dates with no time of day.
  final Set<DateTime> bookedDates;

  /// Whole dollars, for dates that have their own price.
  final Map<DateTime, int> datePrices;
}
