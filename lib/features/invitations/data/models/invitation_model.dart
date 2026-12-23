import '../../domain/entities/invitation.dart';

abstract final class InvitationModel {
  static Invitation fromJson(Map<String, Object?> json) => Invitation(
    eventId: json['eventId']! as String,
    subject: json['subject']! as String,
    message: json['message']! as String,
    photoPath: json['photoPath'] as String?,
  );

  static Map<String, Object?> toJson(Invitation invitation) => {
    'eventId': invitation.eventId,
    'subject': invitation.subject,
    'message': invitation.message,
    'photoPath': invitation.photoPath,
  };
}
