import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  UserProfileModel.fromJson(Map<String, Object?> json)
    : super(
        firstName: json['firstName']! as String,
        lastName: json['lastName']! as String,
        email: json['email']! as String,
        country: json['country']! as String,
        city: json['city']! as String,
        image: json['image'] as String?,
      );

  static Map<String, Object?> toJson(UserProfile profile) => {
    'firstName': profile.firstName,
    'lastName': profile.lastName,
    'email': profile.email,
    'country': profile.country,
    'city': profile.city,
    'image': profile.image,
  };
}
