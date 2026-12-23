typedef Json = Map<String, Object?>;

abstract interface class NotificationDataSource {
  Future<List<Json>> fetchNotifications();

  Future<void> markRead(String? id);
}
