class UserProfile {
  const UserProfile({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.country,
    required this.city,
    this.image,
  });

  final String firstName;
  final String lastName;
  final String email;
  final String country;
  final String city;
  final String? image;

  String get fullName => '$firstName $lastName'.trim();
}
