sealed class MessageContent {
  const MessageContent();
}

final class TextContent extends MessageContent {
  const TextContent(this.text);

  final String text;
}

final class PhotoContent extends MessageContent {
  const PhotoContent(this.image);

  /// `null` when the picture is not available.
  final String? image;
}

final class VoiceContent extends MessageContent {
  const VoiceContent(this.length);

  final Duration length;
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.content,
    required this.sentAt,
    required this.isMine,
  });

  final String id;
  final MessageContent content;
  final DateTime sentAt;
  final bool isMine;
}
