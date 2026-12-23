import '../../domain/entities/chat_message.dart';

class ChatMessageModel extends ChatMessage {
  ChatMessageModel.fromJson(Map<String, Object?> json)
    : super(
        id: json['id']! as String,
        content: _content(json),
        sentAt: DateTime.parse(json['sentAt']! as String),
        isMine: json['isMine']! as bool,
      );

  static MessageContent _content(Map<String, Object?> json) =>
      switch (json['type']) {
        'photo' => PhotoContent(json['image'] as String?),
        'voice' => VoiceContent(Duration(seconds: json['seconds']! as int)),
        _ => TextContent(json['text']! as String),
      };
}
