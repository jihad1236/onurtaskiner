import '../../../../core/utils/result.dart';
import '../repositories/chat_repository.dart';

class RemoveGroupMember {
  const RemoveGroupMember(this._repository);

  final ChatRepository _repository;

  Future<Result<void>> call(String threadId, String memberId) =>
      _repository.removeMember(threadId, memberId);
}
