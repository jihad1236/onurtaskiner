import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_data_source.dart';
import '../models/app_notification_model.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  const NotificationRepositoryImpl(this._source);

  final NotificationDataSource _source;

  @override
  Future<Result<List<AppNotification>>> getNotifications() => guard(
    'Loading notifications',
    () async => (await _source.fetchNotifications())
        .map(AppNotificationModel.fromJson)
        .toList(),
  );

  @override
  Future<Result<void>> markRead([String? id]) =>
      guard('Marking notifications read', () => _source.markRead(id));
}
