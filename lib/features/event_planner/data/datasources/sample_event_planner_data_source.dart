import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/venue_filter.dart';
import 'event_planner_data_source.dart';

/// The design's example content, used until there is a backend.
class SampleEventPlannerDataSource implements EventPlannerDataSource {
  SampleEventPlannerDataSource({DateTime Function() now = DateTime.now})
    : _now = now;

  final DateTime Function() _now;

  final List<Json> _recentSearches = [
    {'venueName': 'Emerald Ballroom', 'city': 'Clearwater, FL'},
    {'venueName': 'Silver Oak Hall', 'city': 'Aspen, CO'},
    {'venueName': 'Ruby Conference Center', 'city': 'Miami Beach, FL'},
  ];

  static const _lorem =
      'Lorem ipsum dolor sit amet consectetur. Interdum ac hac nec etiam. '
      'Augue etiam ornare eu velit ultrices pharetra.';

  static Json _venue(
    String id,
    String image, {
    bool isVerified = false,
    String name = 'The Grand Hall',
    String city = 'New York',
    int capacity = 300,
    int price = 5000,
    VenueType type = VenueType.wedding,
    BookingType booking = BookingType.instant,
  }) => {
    'id': id,
    'name': name,
    'city': city,
    'price': price,
    'type': type.name,
    'bookingType': booking.name,
    'image': image,
    'rating': isVerified ? 5.0 : 4.5,
    'reviewCount': 345,
    'capacity': capacity,
    'description': _lorem,
    'amenities': ['wifi', 'parking', 'airConditioning', 'pool'],
    'isVerified': isVerified,
  };

  static final List<Json> _venues = [
    _venue('grand-hall', AppAssets.venueCathedral),
    _venue('grand-hall-barn', AppAssets.venueHall, isVerified: true),
    _venue('grand-hall-loft', AppAssets.venueBarn),
    _venue(
      'majestic-atrium',
      AppAssets.venueHall,
      name: 'The Majestic Atrium',
      city: 'Clearwater',
      capacity: 200,
      price: 3500,
      type: VenueType.birthday,
      booking: BookingType.request,
    ),
    _venue(
      'regal-chamber',
      AppAssets.venueCathedral,
      name: 'The Regal Chamber',
      city: 'Aspen',
      capacity: 500,
      price: 8000,
      type: VenueType.conference,
    ),
  ];

  Json _event(
    String id,
    String title,
    String subtitle,
    String image, {
    String? status,
    bool isVerified = false,
  }) => {
    'id': id,
    'venueId': 'grand-hall',
    'title': title,
    'subtitle': subtitle,
    'image': image,
    'date': _now().add(const Duration(days: 2, hours: 10)).toIso8601String(),
    'city': 'New York',
    'status': status,
    'isVerified': isVerified,
  };

  @override
  Future<Json> fetchHome() async {
    final spring = _event(
      'spring-fair',
      'The Spring Fair',
      'Lavender Fields Venue',
      AppAssets.eventSpring,
      status: 'confirmed',
    );
    return {
      'nextEvent': spring,
      'featured': [_venues[0], _venues[2]],
      'upcoming': [
        _event(
          'block-party',
          'The Community Block Party',
          'Whispering Pines Lodge',
          AppAssets.eventParty,
          status: 'confirmed',
          isVerified: true,
        ),
        spring,
        _event(
          'picnic',
          'The Evening Picnic',
          'Starlight Garden',
          AppAssets.eventPicnic,
          status: 'inProgress',
        ),
      ],
      'nearby': [_venues[1], _venues[0]],
      'services': [
        {
          'id': 'photography',
          'name': 'Photography',
          'image': AppAssets.servicePhotography,
        },
        {
          'id': 'videography',
          'name': 'Videography',
          'image': AppAssets.serviceVideography,
        },
        {
          'id': 'entertainment',
          'name': 'Entertainment',
          'image': AppAssets.serviceEntertainment,
        },
      ],
    };
  }

  @override
  Future<Json> fetchSearchOverview() async => {
    'recentSearches': [..._recentSearches],
    'recentlyViewed': [
      for (var i = 0; i < 5; i++)
        _event(
          'viewed-$i',
          'The Grand Hall',
          'Wedding',
          AppAssets.thumbHall,
          isVerified: i == 0,
        ),
    ],
  };

  @override
  Future<void> clearRecentSearches() async => _recentSearches.clear();

  @override
  Future<Json> fetchVenueDetails(String venueId) async => {
    'venue': _venues.firstWhere((venue) => venue['id'] == venueId),
    'reviews': [
      for (var i = 0; i < 2; i++)
        {
          'author': 'Floyd Miles',
          'rating': 5,
          'comment': _lorem,
          'date': _now().toIso8601String(),
        },
    ],
  };

  @override
  Future<List<Json>> fetchVenues(VenueFilter filter) async => [
    for (final venue in _venues)
      if (_matches(venue, filter)) venue,
  ];

  // The sample venues have no calendar or area, so dates and area match all.
  bool _matches(Json venue, VenueFilter filter) {
    final capacity = venue['capacity']! as int;
    final price = venue['price']! as int;
    return (filter.city == null || venue['city'] == filter.city) &&
        capacity >= filter.minCapacity &&
        capacity <= filter.maxCapacity &&
        price >= filter.minPrice &&
        price <= filter.maxPrice &&
        (filter.type == null || venue['type'] == filter.type!.name) &&
        (filter.bookingType == null ||
            venue['bookingType'] == filter.bookingType!.name) &&
        (venue['rating']! as double) >= filter.minRating &&
        (!filter.verifiedOnly || venue['isVerified'] == true);
  }

  @override
  Future<List<Json>> fetchComparison(List<String> venueIds) async => [
    for (final id in venueIds)
      for (final venue in _venues.where((venue) => venue['id'] == id))
        {
          'venue': venue,
          'pricing': '\$${venue['price']} for 8 hours',
          'catering': 'In-house catering with customizable menus',
          'parking': '100 car slots',
          'availability': 'Open on weekends',
          'extraServices': 'Event planning support and preferred vendor list',
        },
  ];
}
