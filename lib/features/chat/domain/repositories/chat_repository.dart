import '../../../../core/utils/result.dart';
import '../entities/chat_member.dart';
import '../entities/chat_message.dart';
import '../entities/chat_thread.dart';
import '../entities/conversation.dart';

abstract interface class ChatRepository {
  Future<Result<List<ChatThread>>> getThreads();

  Future<Result<Conversation>> getConversation(String threadId);

  Future<Result<ChatMessage>> sendMessage(String threadId, String text);

  Future<Result<List<ChatMember>>> getMembers(String threadId);

  Future<Result<void>> removeMember(String threadId, String memberId);
}
