import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/conversation.dart';
import 'chat_providers.dart';

final conversationProvider = AsyncNotifierProvider.autoDispose
    .family<ConversationController, Conversation, String>(
      ConversationController.new,
    );

class ConversationController extends AsyncNotifier<Conversation> {
  ConversationController(this.threadId);

  final String threadId;

  @override
  Future<Conversation> build() async =>
      (await ref.watch(getConversationProvider)(threadId)).orThrow;

  /// Returns the reason when the message could not be sent.
  Future<Failure?> send(String text) async {
    final result = await ref.read(sendMessageProvider)(threadId, text);
    final current = state.value;
    if (!ref.mounted || result == null || current == null) return null;

    switch (result) {
      case Ok(:final value):
        state = AsyncData(
          Conversation(
            thread: current.thread,
            messages: [...current.messages, value],
          ),
        );
        ref.invalidate(chatThreadsProvider);
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}
