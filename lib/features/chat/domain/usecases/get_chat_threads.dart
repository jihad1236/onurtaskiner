import '../../../../core/utils/result.dart';
import '../entities/chat_thread.dart';
import '../repositories/chat_repository.dart';

class GetChatThreads {
  const GetChatThreads(this._repository);

  final ChatRepository _repository;

  Future<Result<List<ChatThread>>> call() => _repository.getThreads();
}
