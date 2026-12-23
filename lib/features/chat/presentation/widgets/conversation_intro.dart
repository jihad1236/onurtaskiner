import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/chat_thread.dart';

/// Shown before the first message.
class ConversationIntro extends StatelessWidget {
  const ConversationIntro({required this.thread, super.key});

  final ChatThread thread;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppAvatar(image: thread.image, radius: 52.r),
            SizedBox(height: 16.h),
            Text(thread.name, style: textTheme.titleLarge),
            SizedBox(height: 8.h),
            Text(AppStrings.sayHello, style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
