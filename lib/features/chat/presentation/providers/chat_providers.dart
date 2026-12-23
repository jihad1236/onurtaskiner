import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../data/datasources/sample_chat_data_source.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../../domain/entities/chat_thread.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/usecases/get_chat_threads.dart';
import '../../domain/usecases/get_conversation.dart';
import '../../domain/usecases/get_group_members.dart';
import '../../domain/usecases/remove_group_member.dart';
import '../../domain/usecases/send_message.dart';

final chatRepositoryProvider = Provider<ChatRepository>(
  (ref) => ChatRepositoryImpl(SampleChatDataSource()),
);

final getChatThreadsProvider = Provider(
  (ref) => GetChatThreads(ref.watch(chatRepositoryProvider)),
);

final getConversationProvider = Provider(
  (ref) => GetConversation(ref.watch(chatRepositoryProvider)),
);

final sendMessageProvider = Provider(
  (ref) => SendMessage(ref.watch(chatRepositoryProvider)),
);

final getGroupMembersProvider = Provider(
  (ref) => GetGroupMembers(ref.watch(chatRepositoryProvider)),
);

final removeGroupMemberProvider = Provider(
  (ref) => RemoveGroupMember(ref.watch(chatRepositoryProvider)),
);

final chatThreadsProvider = FutureProvider.autoDispose<List<ChatThread>>(
  (ref) async => (await ref.watch(getChatThreadsProvider)()).orThrow,
);
