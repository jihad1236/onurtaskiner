import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/chat_message.dart';
import 'message_row.dart';

/// Keeps the newest message in view.
class MessageList extends StatelessWidget {
  const MessageList({required this.messages, this.peerImage, super.key});

  final List<ChatMessage> messages;
  final String? peerImage;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      reverse: true,
      padding: EdgeInsets.all(20.r),
      itemCount: messages.length,
      itemBuilder: (context, index) => MessageRow(
        message: messages[messages.length - 1 - index],
        peerImage: peerImage,
      ),
    );
  }
}
