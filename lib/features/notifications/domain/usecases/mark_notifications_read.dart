import '../../../../core/utils/result.dart';
import '../repositories/notification_repository.dart';

class MarkNotificationsRead {
  const MarkNotificationsRead(this._repository);

  final NotificationRepository _repository;

  Future<Result<void>> call([String? id]) => _repository.markRead(id);
}
