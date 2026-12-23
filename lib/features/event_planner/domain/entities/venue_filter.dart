enum VenueType { birthday, wedding, conference }

enum BookingType { instant, request }

/// What the user narrowed the venue list to. The defaults match everything.
class VenueFilter {
  const VenueFilter({
    this.city,
    this.area,
    this.startDate,
    this.endDate,
    this.minCapacity = 0,
    this.maxCapacity = capacityLimit,
    this.minPrice = 0,
    this.maxPrice = priceLimit,
    this.type,
    this.bookingType,
    this.minRating = 0,
    this.verifiedOnly = false,
  });

  static const capacityLimit = 1000;
  static const priceLimit = 10000;

  final String? city;
  final String? area;
  final DateTime? startDate;
  final DateTime? endDate;
  final int minCapacity;
  final int maxCapacity;
  final int minPrice;
  final int maxPrice;
  final VenueType? type;
  final BookingType? bookingType;
  final double minRating;
  final bool verifiedOnly;

  /// Nullable fields take a function, so they can be set back to `null`.
  VenueFilter copyWith({
    String? Function()? city,
    String? Function()? area,
    DateTime? Function()? startDate,
    DateTime? Function()? endDate,
    int? minCapacity,
    int? maxCapacity,
    int? minPrice,
    int? maxPrice,
    VenueType? Function()? type,
    BookingType? Function()? bookingType,
    double? minRating,
    bool? verifiedOnly,
  }) => VenueFilter(
    city: city == null ? this.city : city(),
    area: area == null ? this.area : area(),
    startDate: startDate == null ? this.startDate : startDate(),
    endDate: endDate == null ? this.endDate : endDate(),
    minCapacity: minCapacity ?? this.minCapacity,
    maxCapacity: maxCapacity ?? this.maxCapacity,
    minPrice: minPrice ?? this.minPrice,
    maxPrice: maxPrice ?? this.maxPrice,
    type: type == null ? this.type : type(),
    bookingType: bookingType == null ? this.bookingType : bookingType(),
    minRating: minRating ?? this.minRating,
    verifiedOnly: verifiedOnly ?? this.verifiedOnly,
  );
}
