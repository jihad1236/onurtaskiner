import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/chat_providers.dart';
import '../widgets/chat_thread_tile.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({required this.onOpenThread, super.key});

  final ValueChanged<String> onOpenThread;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const AppPageBar(title: AppStrings.chatTitle),
      body: ref
          .watch(chatThreadsProvider)
          .when(
            data: (threads) => threads.isEmpty
                ? const EmptyState(
                    title: AppStrings.noChats,
                    icon: AppAssets.iconChat,
                  )
                : ListView.builder(
                    itemCount: threads.length,
                    itemBuilder: (context, index) => ChatThreadTile(
                      thread: threads[index],
                      onTap: () => onOpenThread(threads[index].id),
                    ),
                  ),
            error: (error, _) => FailureView(
              message: (error as Failure).message,
              onRetry: () => ref.invalidate(chatThreadsProvider),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
    );
  }
}
