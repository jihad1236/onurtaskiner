class TeamMember {
  const TeamMember({
    required this.id,
    required this.venueId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.position,
  });

  /// Empty for a member who has not been saved yet.
  final String id;
  final String venueId;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String position;

  String get fullName => '$firstName $lastName';
}
