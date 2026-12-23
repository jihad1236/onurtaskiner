import '../../domain/entities/chat_member.dart';

class ChatMemberModel extends ChatMember {
  ChatMemberModel.fromJson(Map<String, Object?> json)
    : super(
        id: json['id']! as String,
        name: json['name']! as String,
        image: json['image'] as String?,
      );
}
