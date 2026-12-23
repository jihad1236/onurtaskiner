import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/venue_draft.dart';
import 'venue_owner_data_source.dart';

/// In-memory data until the API exists. Changes last for this run only.
///
/// A new owner starts empty. Adding the first venue brings sample requests and
/// reviews, so the rest of the flow can be tried.
class SampleVenueOwnerDataSource implements VenueOwnerDataSource {
  SampleVenueOwnerDataSource({DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final List<Json> _venues = [];
  final List<Json> _bookings = [];
  final List<Json> _reviews = [];
  bool _hasPaymentDetails = false;
  int _lastId = 0;

  @override
  Future<Json> fetchDashboard() async {
    final now = _now();
    var total = 0;
    var thisMonth = 0;
    for (final booking in _bookings) {
      final status = booking['status'];
      if (status != 'inProgress' && status != 'completed') continue;
      final price = booking['price'] as int? ?? 0;
      total += price;
      final date = DateTime.parse(booking['date']! as String);
      if (date.year == now.year && date.month == now.month) thisMonth += price;
    }

    return {
      'total': total,
      'thisMonth': thisMonth,
      'pendingBookings': _bookings
          .where((booking) => booking['status'] == 'requested')
          .length,
      'trendPercent': total == 0 ? 0.0 : 12.5,
      'hasPaymentDetails': _hasPaymentDetails,
      'reviews': [
        for (final review in _reviews) {...review},
      ],
    };
  }

  @override
  Future<List<Json>> fetchVenues() async => [
    for (final venue in _venues) {...venue},
  ];

  @override
  Future<void> saveVenue(VenueDraft draft) async {
    final fields = <String, Object?>{
      'name': draft.name,
      'location': draft.location,
      'guests': draft.guests,
      'coverImage': draft.coverImage ?? AppAssets.venueHall,
      'planImage': draft.planImage ?? AppAssets.decorationPlan,
      'amenities': [...draft.amenities],
      'decorations': {
        for (final entry in draft.decorations.entries)
          entry.key: [...entry.value],
      },
    };

    if (draft.id case final id?) {
      _venue(id).addAll(fields);
      for (final booking in _bookings) {
        if (booking['venueId'] == id) booking['venueName'] = draft.name;
      }
      return;
    }

    final venue = <String, Object?>{
      'id': 'venue-${++_lastId}',
      'rating': 0.0,
      'reviewCount': 0,
      'datePrices': <String, Object?>{},
      ...fields,
    };
    _venues.add(venue);
    if (_venues.length == 1) _addSampleActivity(venue);
  }

  @override
  Future<void> setDatePrice(String venueId, DateTime date, int price) async {
    final venue = _venue(venueId);
    venue['datePrices'] = {
      ...venue['datePrices']! as Map<String, Object?>,
      date.toIso8601String(): price,
    };
  }

  @override
  Future<List<Json>> fetchBookings() async => [
    for (final booking in _bookings) {...booking},
  ];

  @override
  Future<void> setBookingPrice(String bookingId, int price) async {
    _booking(bookingId)['price'] = price;
  }

  @override
  Future<void> respond(String bookingId, {required bool accept}) async {
    _booking(bookingId)['status'] = accept ? 'inProgress' : 'declined';
  }

  @override
  Future<void> markPaymentDetailsAdded() async => _hasPaymentDetails = true;

  Json _venue(String id) => _venues.firstWhere((venue) => venue['id'] == id);

  Json _booking(String id) =>
      _bookings.firstWhere((booking) => booking['id'] == id);

  void _addSampleActivity(Json venue) {
    final now = _now();
    final id = venue['id']! as String;

    void booking(
      String title,
      String eventType,
      String status,
      int days,
      String image, {
      int? price,
    }) => _bookings.add({
      'id': 'request-${++_lastId}',
      'title': title,
      'venueId': id,
      'venueName': venue['name'],
      'city': venue['location'],
      'date': DateTime(
        now.year,
        now.month,
        now.day + days,
        10,
      ).toIso8601String(),
      'timeRange': '10:00am-4:00pm',
      'organizer': 'John Doe Events',
      'guests': 100,
      'eventType': eventType,
      'status': status,
      'image': image,
      'price': price,
      'services': ['Photography', 'Videography'],
      'decorations': {
        'Table Shape': 'Round',
        'Flower Color': 'Red',
        'Seating Style': 'Banquet',
        'Fragrance': 'Sweet',
      },
    });

    booking(
      "John's Birthday",
      'Birthday',
      'requested',
      12,
      AppAssets.eventParty,
    );
    booking(
      'Corporate Event',
      'Corporate',
      'requested',
      20,
      AppAssets.categoryCorporate,
      price: 5000,
    );
    booking(
      'Product Launch',
      'Launch',
      'inProgress',
      30,
      AppAssets.categoryLaunch,
      price: 8000,
    );
    booking(
      'Team Building Retreat',
      'Corporate',
      'completed',
      -40,
      AppAssets.eventPicnic,
      price: 6500,
    );

    void review(String author, String avatar, int daysAgo, String comment) =>
        _reviews.add({
          'venueId': id,
          'author': author,
          'avatar': avatar,
          'rating': 5,
          'date': now.subtract(Duration(days: daysAgo)).toIso8601String(),
          'comment': comment,
        });

    review(
      'Floyd Miles',
      AppAssets.person1,
      0,
      'Beautiful hall and a very helpful team. Setup was ready on time.',
    );
    review(
      'Renee Ellis',
      AppAssets.person2,
      2,
      'Great lighting and sound. Our guests are still talking about it.',
    );
    venue['rating'] = 5.0;
    venue['reviewCount'] = 2;
  }
}
