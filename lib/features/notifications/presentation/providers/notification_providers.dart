import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/sample_notification_data_source.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../domain/usecases/get_notifications.dart';
import '../../domain/usecases/mark_notifications_read.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => NotificationRepositoryImpl(SampleNotificationDataSource()),
);

final getNotificationsProvider = Provider(
  (ref) => GetNotifications(ref.watch(notificationRepositoryProvider)),
);

final markNotificationsReadProvider = Provider(
  (ref) => MarkNotificationsRead(ref.watch(notificationRepositoryProvider)),
);
