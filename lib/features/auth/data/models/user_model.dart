import '../../domain/entities/user.dart';

/// JSON form of [User].
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    super.fullName,
    super.bio,
    super.phoneNumber,
    super.location,
    super.postalCode,
    super.profileImageUrl,
    super.coverImageUrl,
  });

  factory UserModel.fromJson(Map<String, Object?> json) => UserModel(
    id: json['id']! as String,
    email: json['email']! as String,
    fullName: json['fullName'] as String?,
    bio: json['bio'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    location: json['location'] as String?,
    postalCode: json['postalCode'] as String?,
    profileImageUrl: json['profileImageUrl'] as String?,
    coverImageUrl: json['coverImageUrl'] as String?,
  );
}
