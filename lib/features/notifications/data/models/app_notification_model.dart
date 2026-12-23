import '../../domain/entities/app_notification.dart';

class AppNotificationModel extends AppNotification {
  AppNotificationModel.fromJson(Map<String, Object?> json)
    : super(
        id: json['id']! as String,
        message: json['message']! as String,
        receivedAt: DateTime.parse(json['receivedAt']! as String),
        image: json['image'] as String?,
        isRead: json['isRead'] as bool? ?? false,
      );
}
