import '../../domain/entities/recent_search.dart';

/// JSON form of [RecentSearch].
class RecentSearchModel extends RecentSearch {
  const RecentSearchModel({required super.venueName, required super.city});

  factory RecentSearchModel.fromJson(Map<String, Object?> json) =>
      RecentSearchModel(
        venueName: json['venueName']! as String,
        city: json['city']! as String,
      );
}
