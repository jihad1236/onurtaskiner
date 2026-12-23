import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/chat_member.dart';

class MemberTile extends StatelessWidget {
  const MemberTile({required this.member, required this.onRemove, super.key});

  final ChatMember member;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outline, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          AppAvatar(image: member.image, radius: 18.r),
          SizedBox(width: 12.w),
          Expanded(child: Text(member.name, style: theme.textTheme.bodyLarge)),
          OutlinedButton(
            onPressed: onRemove,
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
              shape: const StadiumBorder(),
              visualDensity: VisualDensity.compact,
            ),
            child: const Text(AppStrings.removeMember),
          ),
        ],
      ),
    );
  }
}
