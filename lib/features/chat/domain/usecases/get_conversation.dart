import '../../../../core/utils/result.dart';
import '../entities/conversation.dart';
import '../repositories/chat_repository.dart';

class GetConversation {
  const GetConversation(this._repository);

  final ChatRepository _repository;

  Future<Result<Conversation>> call(String threadId) =>
      _repository.getConversation(threadId);
}
