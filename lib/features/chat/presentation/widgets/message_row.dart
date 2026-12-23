import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../domain/entities/chat_message.dart';
import 'photo_bubble.dart';
import 'text_bubble.dart';
import 'voice_bubble.dart';

class MessageRow extends StatelessWidget {
  const MessageRow({required this.message, this.peerImage, super.key});

  final ChatMessage message;
  final String? peerImage;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final bubble = switch (message.content) {
      TextContent(:final text) => TextBubble(
        text: text,
        sentAt: message.sentAt,
        isMine: mine,
      ),
      PhotoContent(:final image) => PhotoBubble(image: image),
      VoiceContent(:final length) => VoiceBubble(length: length),
    };

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: mine
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!mine) ...[
            AppAvatar(image: peerImage, radius: 16.r),
            SizedBox(width: 8.w),
          ],
          Flexible(child: bubble),
        ],
      ),
    );
  }
}
