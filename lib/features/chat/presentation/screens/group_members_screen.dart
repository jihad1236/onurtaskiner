import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/conversation_controller.dart';
import '../providers/group_members_controller.dart';
import '../widgets/group_members_list.dart';

class GroupMembersScreen extends ConsumerWidget {
  const GroupMembersScreen({
    required this.threadId,
    required this.onBack,
    this.bottomNavigationBar,
    super.key,
  });

  final String threadId;
  final VoidCallback onBack;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = groupMembersProvider(threadId);
    final thread = ref.watch(conversationProvider(threadId)).value?.thread;

    Future<void> remove(String memberId) async {
      final failure = await ref.read(provider.notifier).remove(memberId);
      if (failure != null && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      }
    }

    return Scaffold(
      appBar: AppPageBar(title: '', onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: ref
          .watch(provider)
          .when(
            data: (members) => GroupMembersList(
              thread: thread,
              members: members,
              onRemove: remove,
            ),
            error: (error, _) => FailureView(
              message: (error as Failure).message,
              onRetry: () => ref.invalidate(provider),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
    );
  }
}
