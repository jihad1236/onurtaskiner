import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/team_member.dart';

class MemberRow extends StatelessWidget {
  const MemberRow({
    required this.member,
    required this.trailing,
    this.onTap,
    super.key,
  });

  final TeamMember member;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
        child: ListTile(
          onTap: onTap,
          leading: const AppAvatar(radius: 20),
          title: Text(member.fullName, style: theme.textTheme.labelLarge),
          subtitle: Text(member.position, style: theme.textTheme.bodySmall),
          trailing: trailing,
        ),
      ),
    );
  }
}
