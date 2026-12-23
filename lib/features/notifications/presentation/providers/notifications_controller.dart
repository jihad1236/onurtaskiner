import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/app_notification.dart';
import 'notification_providers.dart';

final notificationsProvider =
    AsyncNotifierProvider.autoDispose<
      NotificationsController,
      List<AppNotification>
    >(NotificationsController.new);

class NotificationsController extends AsyncNotifier<List<AppNotification>> {
  @override
  Future<List<AppNotification>> build() async =>
      (await ref.watch(getNotificationsProvider)()).orThrow;

  /// Marks every notification when [id] is `null`.
  Future<void> markRead([String? id]) async {
    final result = await ref.read(markNotificationsReadProvider)(id);
    // A failure leaves the list unread, which says enough.
    if (!ref.mounted || result is Err) return;
    ref.invalidateSelf();
  }
}
