import '../../../../core/constants/app_assets.dart';
import 'booking_data_source.dart';

/// Keeps bookings in memory until the booking API exists. No money moves.
class SampleBookingDataSource implements BookingDataSource {
  SampleBookingDataSource({DateTime Function() now = DateTime.now})
    : _now = now {
    _records.addAll([
      _record('jhon-birthday', 'Jhon’s Birthday', 'confirmed', 14),
      _record('summer-festival', 'Summer Festival', 'pending', 30),
      _record('winter-gala', 'Winter Gala', 'completed', -20),
    ]);
  }

  final DateTime Function() _now;
  final _records = <Json>[];
  var _created = 0;

  @override
  Future<List<Json>> fetchBookings() async => [
    for (final record in _records) record['booking']! as Json,
  ];

  @override
  Future<Json> fetchFormOptions(String venueId) async => {
    'venue': _venue(venueId),
    'eventTypes': ['Birthday', 'Wedding', 'Corporate', 'Concert'],
    'decorations': {
      'tableShape': ['Round', 'Rectangle', 'Square'],
      'seatingStyle': ['Theater Style', 'Banquet', 'Circle'],
      'lightingStyle': ['Spotlighting', 'Warm Yellow', 'Ambient'],
      'flowerColor': ['Red', 'White', 'Pink'],
      'flowerType': ['Roses', 'Lilies', 'Orchids'],
      'fragrance': ['Floral Scents', 'Sweet', 'None'],
      'tableclothColor': ['White', 'Ivory', 'Navy'],
      'stageDecor': ['LED Backdrops', 'Flower Arch', 'None'],
    },
    'services': ['Photography', 'Videography', 'Catering', 'DJ'],
  };

  @override
  Future<Json> createBooking(Json draft) async {
    final record = <String, Object?>{
      'booking': <String, Object?>{
        'id': 'booking-${++_created}',
        'title': draft['eventName'],
        'venueName': 'The Grand Hall',
        'city': 'New York',
        'date': draft['date'],
        'totalCost': _price,
        'status': 'pending',
      },
      'venue': _venue(draft['venueId']! as String),
      'organizer': draft['plannerName'],
      'startMinutes': draft['startMinutes'],
      'endMinutes': draft['endMinutes'],
      'guests': draft['guests'],
      'eventType': draft['eventType'],
      'decorations': draft['decorations'],
      'services': draft['services'],
      'paid': 0,
    };
    _records.insert(0, record);
    return record;
  }

  @override
  Future<Json> fetchDetails(String bookingId) async => _find(bookingId);

  @override
  Future<List<String>> fetchPaymentMethods() async => [
    'mastercard',
    'debit',
    'visa',
    'paypal',
    'klarna',
  ];

  @override
  Future<void> payDeposit(String bookingId, String method) async {
    final record = _find(bookingId);
    final booking = record['booking']! as Json;
    record['paid'] = (booking['totalCost']! as int) ~/ 10;
    record['booking'] = {...booking, 'status': 'confirmed'};
  }

  static const _price = 8000;

  Json _find(String bookingId) => _records.firstWhere(
    (record) => (record['booking']! as Json)['id'] == bookingId,
  );

  DateTime get _today {
    final now = _now();
    return DateTime(now.year, now.month, now.day);
  }

  Json _venue(String id) => {
    'id': id,
    'name': 'The Grand Hall',
    'cover': AppAssets.bookingHallCover,
    'decorationPlan': AppAssets.decorationPlan,
    'rating': 5.0,
    'reviewCount': 345,
    'amenities': ['wifi', 'parking', 'airConditioning', 'pool'],
    'pricePerDay': _price,
    'bookedDates': [
      for (final offset in [3, 4, 9, 11, 17])
        _today.add(Duration(days: offset)).toIso8601String(),
    ],
  };

  Json _record(String id, String title, String status, int inDays) => {
    'booking': <String, Object?>{
      'id': id,
      'title': title,
      'venueName': 'ABC Place',
      'city': 'New York',
      'date': _today.add(Duration(days: inDays)).toIso8601String(),
      'totalCost': 5000,
      'status': status,
    },
    'venue': _venue('grand-hall'),
    'organizer': 'John Doe Events',
    'startMinutes': 10 * 60,
    'endMinutes': 16 * 60,
    'guests': 100,
    'eventType': 'Birthday',
    'decorations': <String, Object?>{
      'tableShape': 'Round',
      'flowerColor': 'Red',
      'seatingStyle': 'Banquet',
      'fragrance': 'Sweet',
      'lightingStyle': 'Warm Yellow',
      'tableclothColor': 'White',
      'stageDecor': 'LED Backdrops',
    },
    'services': ['Photography', 'Videography'],
    'paid': status == 'pending' ? 0 : 500,
  };
}
