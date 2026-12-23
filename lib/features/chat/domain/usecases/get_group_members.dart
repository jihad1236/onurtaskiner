import '../../../../core/utils/result.dart';
import '../entities/chat_member.dart';
import '../repositories/chat_repository.dart';

class GetGroupMembers {
  const GetGroupMembers(this._repository);

  final ChatRepository _repository;

  Future<Result<List<ChatMember>>> call(String threadId) =>
      _repository.getMembers(threadId);
}
