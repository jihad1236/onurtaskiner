import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/chat_member.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/chat_thread.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_data_source.dart';
import '../models/chat_member_model.dart';
import '../models/chat_message_model.dart';
import '../models/chat_thread_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  const ChatRepositoryImpl(this._source);

  final ChatDataSource _source;

  @override
  Future<Result<List<ChatThread>>> getThreads() => guard(
    'Loading chats',
    () async =>
        (await _source.fetchThreads()).map(ChatThreadModel.fromJson).toList()
          ..sort((a, b) => b.lastActive.compareTo(a.lastActive)),
  );

  @override
  Future<Result<Conversation>> getConversation(String threadId) =>
      guard('Loading a conversation', () async {
        final json = await _source.fetchConversation(threadId);
        return Conversation(
          thread: ChatThreadModel.fromJson(json['thread']! as Json),
          messages: [
            for (final message in json['messages']! as List<Object?>)
              ChatMessageModel.fromJson(message! as Json),
          ],
        );
      });

  @override
  Future<Result<ChatMessage>> sendMessage(String threadId, String text) =>
      guard(
        'Sending a message',
        () async => ChatMessageModel.fromJson(
          await _source.sendMessage(threadId, text),
        ),
      );

  @override
  Future<Result<List<ChatMember>>> getMembers(String threadId) => guard(
    'Loading members',
    () async => (await _source.fetchMembers(
      threadId,
    )).map(ChatMemberModel.fromJson).toList(),
  );

  @override
  Future<Result<void>> removeMember(String threadId, String memberId) => guard(
    'Removing a member',
    () => _source.removeMember(threadId, memberId),
  );
}
