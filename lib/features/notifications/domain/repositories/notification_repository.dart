import '../../../../core/utils/result.dart';
import '../entities/app_notification.dart';

abstract interface class NotificationRepository {
  Future<Result<List<AppNotification>>> getNotifications();

  /// Marks every notification when [id] is `null`.
  Future<Result<void>> markRead([String? id]);
}
