import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/guard.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/chat_member.dart';
import 'chat_providers.dart';

final groupMembersProvider = AsyncNotifierProvider.autoDispose
    .family<GroupMembersController, List<ChatMember>, String>(
      GroupMembersController.new,
    );

class GroupMembersController extends AsyncNotifier<List<ChatMember>> {
  GroupMembersController(this.threadId);

  final String threadId;

  @override
  Future<List<ChatMember>> build() async =>
      (await ref.watch(getGroupMembersProvider)(threadId)).orThrow;

  /// Returns the reason when the member could not be removed.
  Future<Failure?> remove(String memberId) async {
    final result = await ref.read(removeGroupMemberProvider)(
      threadId,
      memberId,
    );
    final members = state.value;
    if (!ref.mounted || members == null) return null;

    switch (result) {
      case Ok():
        state = AsyncData([
          for (final member in members)
            if (member.id != memberId) member,
        ]);
        return null;
      case Err(:final failure):
        return failure;
    }
  }
}
