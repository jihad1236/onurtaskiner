import '../../domain/entities/service_provider.dart';

/// JSON form of [ServiceProvider].
class ServiceProviderModel extends ServiceProvider {
  const ServiceProviderModel({
    required super.id,
    required super.categoryId,
    required super.name,
    required super.profession,
    required super.city,
    required super.address,
    required super.price,
    required super.rating,
    required super.projectCount,
    required super.isVerified,
    super.avatar,
  });

  factory ServiceProviderModel.fromJson(Map<String, Object?> json) =>
      ServiceProviderModel(
        id: json['id']! as String,
        categoryId: json['categoryId']! as String,
        name: json['name']! as String,
        profession: json['profession']! as String,
        city: json['city']! as String,
        address: json['address']! as String,
        price: (json['price']! as num).toDouble(),
        rating: (json['rating']! as num).toDouble(),
        projectCount: json['projectCount']! as int,
        isVerified: json['isVerified']! as bool,
        avatar: json['avatar'] as String?,
      );
}
