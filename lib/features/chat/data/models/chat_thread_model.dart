import '../../domain/entities/chat_thread.dart';

class ChatThreadModel extends ChatThread {
  ChatThreadModel.fromJson(Map<String, Object?> json)
    : super(
        id: json['id']! as String,
        name: json['name']! as String,
        preview: json['preview']! as String,
        lastActive: DateTime.parse(json['lastActive']! as String),
        image: json['image'] as String?,
        isOnline: json['isOnline'] as bool? ?? false,
        isGroup: json['isGroup'] as bool? ?? false,
      );
}
