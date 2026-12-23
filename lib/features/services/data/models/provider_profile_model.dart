import '../../domain/entities/portfolio_work.dart';
import '../../domain/entities/provider_profile.dart';
import '../../domain/entities/provider_review.dart';
import 'service_provider_model.dart';

/// JSON form of [ProviderProfile].
class ProviderProfileModel extends ProviderProfile {
  const ProviderProfileModel({
    required super.provider,
    required super.coverImage,
    required super.works,
    required super.reviews,
    required super.reviewCount,
    required super.starShares,
    required super.bookedDays,
  });

  factory ProviderProfileModel.fromJson(Map<String, Object?> json) {
    List<Map<String, Object?>> objects(String key) =>
        (json[key]! as List<Object?>).cast<Map<String, Object?>>();

    return ProviderProfileModel(
      provider: ServiceProviderModel.fromJson(
        json['provider']! as Map<String, Object?>,
      ),
      coverImage: json['coverImage']! as String,
      works: [
        for (final work in objects('works'))
          PortfolioWork(
            title: work['title']! as String,
            image: work['image']! as String,
          ),
      ],
      reviews: [
        for (final review in objects('reviews'))
          ProviderReview(
            author: review['author']! as String,
            rating: review['rating']! as int,
            comment: review['comment']! as String,
            date: DateTime.parse(review['date']! as String),
          ),
      ],
      reviewCount: json['reviewCount']! as int,
      starShares: [
        for (final share in json['starShares']! as List<Object?>)
          (share! as num).toDouble(),
      ],
      bookedDays: {
        for (final day in json['bookedDays']! as List<Object?>)
          DateTime.parse(day! as String),
      },
    );
  }
}
