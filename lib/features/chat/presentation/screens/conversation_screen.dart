import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/conversation_controller.dart';
import '../widgets/conversation_app_bar.dart';
import '../widgets/conversation_intro.dart';
import '../widgets/message_composer.dart';
import '../widgets/message_list.dart';

/// A one-to-one or group conversation.
class ConversationScreen extends ConsumerWidget {
  const ConversationScreen({
    required this.threadId,
    required this.onBack,
    required this.onOpenMembers,
    super.key,
  });

  final String threadId;
  final VoidCallback onBack;

  /// Only offered for groups.
  final VoidCallback onOpenMembers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = conversationProvider(threadId);
    final conversation = ref.watch(provider);
    final thread = conversation.value?.thread;

    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.isTinted
          ? Color.alphaBlend(
              colors.primary.withValues(alpha: 0.12),
              colors.surface,
            )
          : null,
      appBar: ConversationAppBar(
        thread: thread,
        onBack: onBack,
        onOpenMembers: (thread?.isGroup ?? false) ? onOpenMembers : null,
      ),
      body: SafeArea(
        child: conversation.when(
          data: (value) => Column(
            children: [
              Expanded(
                child: value.messages.isEmpty
                    ? ConversationIntro(thread: value.thread)
                    : MessageList(
                        messages: value.messages,
                        peerImage: value.thread.image,
                      ),
              ),
              MessageComposer(onSend: ref.read(provider.notifier).send),
            ],
          ),
          error: (error, _) => FailureView(
            message: (error as Failure).message,
            onRetry: () => ref.invalidate(provider),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
