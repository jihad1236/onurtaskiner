import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/chat_member.dart';
import '../../domain/entities/chat_thread.dart';
import 'member_tile.dart';

class GroupMembersList extends StatelessWidget {
  const GroupMembersList({
    required this.thread,
    required this.members,
    required this.onRemove,
    super.key,
  });

  final ChatThread? thread;
  final List<ChatMember> members;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      itemCount: members.length + 1,
      itemBuilder: (context, index) {
        if (index > 0) {
          final member = members[index - 1];
          return MemberTile(
            member: member,
            onRemove: () => onRemove(member.id),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: AppAvatar(image: thread?.image, radius: 52.r),
            ),
            SizedBox(height: 16.h),
            Text(
              thread?.name ?? '',
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            SizedBox(height: 24.h),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.add_box),
              title: Text(AppStrings.addMembers, style: textTheme.bodyLarge),
              onTap: () => showComingSoon(context),
            ),
            SizedBox(height: 12.h),
            Text(
              '${members.length} ${AppStrings.membersSuffix}',
              style: textTheme.bodyMedium,
            ),
          ],
        );
      },
    );
  }
}
