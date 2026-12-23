import 'chat_message.dart';
import 'chat_thread.dart';

class Conversation {
  const Conversation({required this.thread, required this.messages});

  final ChatThread thread;

  /// Oldest first.
  final List<ChatMessage> messages;
}
