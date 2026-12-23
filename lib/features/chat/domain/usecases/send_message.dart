import '../../../../core/utils/result.dart';
import '../entities/chat_message.dart';
import '../repositories/chat_repository.dart';

class SendMessage {
  const SendMessage(this._repository);

  final ChatRepository _repository;

  /// Returns `null` for a blank message, which is never sent.
  Future<Result<ChatMessage>?> call(String threadId, String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return null;
    return _repository.sendMessage(threadId, trimmed);
  }
}
