import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/chat_thread.dart';

class ChatThreadTile extends StatelessWidget {
  const ChatThreadTile({required this.thread, required this.onTap, super.key});

  final ChatThread thread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
      leading: AppAvatar(image: thread.image, radius: 24.r),
      title: Text(
        thread.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.titleMedium,
      ),
      subtitle: Text(
        thread.preview,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.bodySmall,
      ),
      trailing: Text(
        Formatters.date(thread.lastActive, pattern: 'H:mm'),
        style: textTheme.bodySmall,
      ),
    );
  }
}
