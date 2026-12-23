class User {
  const User({
    required this.id,
    required this.email,
    this.fullName,
    this.bio,
    this.phoneNumber,
    this.location,
    this.postalCode,
    this.profileImageUrl,
    this.coverImageUrl,
  });

  final String id;
  final String email;
  final String? fullName;
  final String? bio;
  final String? phoneNumber;
  final String? location;
  final String? postalCode;
  final String? profileImageUrl;
  final String? coverImageUrl;
}
