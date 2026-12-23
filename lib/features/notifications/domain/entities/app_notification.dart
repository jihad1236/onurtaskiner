class AppNotification {
  const AppNotification({
    required this.id,
    required this.message,
    required this.receivedAt,
    this.image,
    this.isRead = false,
  });

  final String id;
  final String message;
  final DateTime receivedAt;
  final String? image;
  final bool isRead;
}
