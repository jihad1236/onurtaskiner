class ServiceProvider {
  const ServiceProvider({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.profession,
    required this.city,
    required this.address,
    required this.price,
    required this.rating,
    required this.projectCount,
    required this.isVerified,
    this.avatar,
  });

  final String id;
  final String categoryId;
  final String name;
  final String profession;
  final String city;
  final String address;
  final double price;
  final double rating;
  final int projectCount;
  final bool isVerified;
  final String? avatar;
}
