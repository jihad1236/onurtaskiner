import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/booking_request.dart';
import 'services_data_source.dart';

/// In-memory data until the API exists. Changes last for this run only.
///
/// There is no provider to answer a request, so reading a new booking a second
/// time reports it as accepted.
class SampleServicesDataSource implements ServicesDataSource {
  SampleServicesDataSource({DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final Map<String, Json> _bookings = {};
  final Map<String, List<Json>> _addedReviews = {};
  final Set<String> _seen = {};

  static const _categories = [
    (
      'photography',
      'Photography',
      'Photographers',
      AppAssets.servicePhotography,
    ),
    (
      'videography',
      'Videography',
      'Videographers',
      AppAssets.serviceVideography,
    ),
    ('catering', 'Catering', 'Caterers', AppAssets.serviceCatering),
    ('dj', 'DJ', 'DJs', AppAssets.serviceDj),
    (
      'entertainment',
      'Entertainment',
      'Entertainers',
      AppAssets.serviceEntertainment,
    ),
  ];

  static const _professions = {
    'photography': 'Photographer',
    'videography': 'Videographer',
    'catering': 'Caterer',
    'dj': 'DJ',
    'entertainment': 'Entertainer',
  };

  static const _people = [
    ('ronald', 'Ronald Richards', AppAssets.providerRonald, true),
    ('thaddeus', 'Thaddeus Mercer', AppAssets.provider1, true),
    ('amelia', 'Amelia Stone', AppAssets.provider2, true),
    ('jordan', 'Jordan Blake', AppAssets.provider3, false),
    ('nadia', 'Nadia Rahman', AppAssets.provider4, false),
    ('oscar', 'Oscar Lane', AppAssets.provider5, false),
  ];

  @override
  Future<List<Json>> fetchCategories() async => [
    for (final (id, name, title, image) in _categories)
      {'id': id, 'name': name, 'providersTitle': title, 'image': image},
  ];

  @override
  Future<List<Json>> fetchProviders(String categoryId) async => [
    for (final person in _people) _provider(categoryId, person.$1),
  ];

  /// Provider ids are `<category>-<person>`.
  Json _provider(String categoryId, String personId) {
    final (_, name, avatar, isVerified) = _people.firstWhere(
      (person) => person.$1 == personId,
    );
    return {
      'id': '$categoryId-$personId',
      'categoryId': categoryId,
      'name': name,
      'profession': _professions[categoryId]!,
      'city': 'New York',
      'address': 'Radio Colony, Savar',
      'price': 100,
      'rating': 4.5,
      'projectCount': 10,
      'isVerified': isVerified,
      'avatar': avatar,
    };
  }

  Json _providerById(String providerId) {
    final [category, person] = providerId.split('-');
    return _provider(category, person);
  }

  @override
  Future<Json> fetchProfile(String providerId) async {
    final provider = _providerById(providerId);
    final today = _now();
    final added = _addedReviews[providerId] ?? const [];
    return {
      'provider': provider,
      'coverImage': AppAssets.studioCover,
      'works': [
        for (final image in [AppAssets.work1, AppAssets.work2, AppAssets.work3])
          {'title': 'Wedding ${provider['profession']} work', 'image': image},
      ],
      'reviews': [
        ...added,
        for (var i = 0; i < 2; i++)
          {
            'author': 'Floyd Miles',
            'rating': 5,
            'comment':
                'Lorem ipsum dolor sit amet consectetur. Interdum ac hac nec '
                'etiam. Augue etiam ornare eu velit ultrices pharetra.',
            'date': today.toIso8601String(),
          },
      ],
      'reviewCount': 234 + added.length,
      'starShares': [0.75, 0.10, 0.0, 0.15, 0.0],
      'bookedDays': [
        for (final offset in [3, 4, 9, 15, 16])
          DateTime(
            today.year,
            today.month,
            today.day + offset,
          ).toIso8601String(),
      ],
    };
  }

  @override
  Future<void> addReview(
    String providerId, {
    required int rating,
    required String comment,
  }) async {
    _addedReviews.putIfAbsent(providerId, () => []).insert(0, {
      'author': 'You',
      'rating': rating,
      'comment': comment,
      'date': _now().toIso8601String(),
    });
  }

  @override
  Future<Json> sendRequest(BookingRequest request) async {
    final id = 'booking-${_bookings.length + 1}';
    return _bookings[id] = {
      'id': id,
      'provider': _providerById(request.providerId),
      'request': {
        'eventName': request.eventName,
        'plannerName': request.plannerName,
        'venue': request.venue,
        'location': request.location,
        'startsAt': request.startsAt.toIso8601String(),
        'endsAt': request.endsAt.toIso8601String(),
        'guests': request.guests,
        'eventType': request.eventType,
      },
      'price': 1200,
      'totalCost': 8000,
      'paid': 0,
      'status': 'requested',
    };
  }

  @override
  Future<Json> fetchBooking(String bookingId) async {
    final booking = _bookings[bookingId]!;
    if (!_seen.add(bookingId) && booking['status'] == 'requested') {
      booking['status'] = 'accepted';
    }
    return booking;
  }

  @override
  Future<Json> payBooking(String bookingId) async {
    final booking = _bookings[bookingId]!;
    final total = booking['totalCost']! as num;
    final paid = booking['paid']! as num;
    return booking
      ..['paid'] = paid == 0 ? total * 0.1 : total
      ..['status'] = 'confirmed';
  }
}
