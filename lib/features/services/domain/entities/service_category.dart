class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.name,
    required this.providersTitle,
    required this.image,
  });

  final String id;
  final String name;

  /// What the people offering it are called, such as "Photographers".
  final String providersTitle;
  final String image;
}
