import '../../domain/entities/service_category.dart';

/// JSON form of [ServiceCategory].
class ServiceCategoryModel extends ServiceCategory {
  const ServiceCategoryModel({
    required super.id,
    required super.name,
    required super.providersTitle,
    required super.image,
  });

  factory ServiceCategoryModel.fromJson(Map<String, Object?> json) =>
      ServiceCategoryModel(
        id: json['id']! as String,
        name: json['name']! as String,
        providersTitle: json['providersTitle']! as String,
        image: json['image']! as String,
      );
}
