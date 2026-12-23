import '../../domain/entities/team_member.dart';

/// JSON form of [TeamMember].
class TeamMemberModel extends TeamMember {
  const TeamMemberModel({
    required super.id,
    required super.venueId,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.phone,
    required super.position,
  });

  factory TeamMemberModel.fromJson(Map<String, Object?> json) =>
      TeamMemberModel(
        id: json['id']! as String,
        venueId: json['venueId']! as String,
        firstName: json['firstName']! as String,
        lastName: json['lastName']! as String,
        email: json['email']! as String,
        phone: json['phone']! as String,
        position: json['position']! as String,
      );
}
