import '../../../../core/constants/app_assets.dart';
import 'notification_data_source.dart';

/// In-memory notifications until the API exists.
class SampleNotificationDataSource implements NotificationDataSource {
  static const _samples = [
    (
      'Your Grand Ballroom booking has been confirmed for April 10, 2025.',
      AppAssets.notice1,
      0,
    ),
    ('The venue owner wants to contact you.', AppAssets.notice2, 10),
    ('Book this week and get a 20% discount.', AppAssets.notice3, 15),
    (
      'Your event setup has been scheduled for April 9, 2025.',
      AppAssets.notice4,
      20,
    ),
    (
      'The catering menu has been updated for your event.',
      AppAssets.notice5,
      25,
    ),
    (
      'A special DJ is available for your date, reserve now!',
      AppAssets.notice6,
      60,
    ),
    (
      'Your seating arrangement options are ready for review.',
      AppAssets.notice7,
      90,
    ),
    ("Don't forget to choose your decoration.", AppAssets.notice8, 120),
  ];

  final List<Json> _items = [
    for (final (index, (message, image, minutesAgo)) in _samples.indexed)
      {
        'id': 'notice-$index',
        'message': message,
        'image': image,
        'receivedAt': DateTime.now()
            .subtract(Duration(minutes: minutesAgo))
            .toIso8601String(),
        'isRead': !const {0, 1, 6}.contains(index),
      },
  ];

  @override
  Future<List<Json>> fetchNotifications() async => [..._items];

  @override
  Future<void> markRead(String? id) async {
    for (var i = 0; i < _items.length; i++) {
      if (id == null || _items[i]['id'] == id) {
        _items[i] = {..._items[i], 'isRead': true};
      }
    }
  }
}
