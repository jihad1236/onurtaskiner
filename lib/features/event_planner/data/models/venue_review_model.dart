import '../../domain/entities/venue_review.dart';

/// JSON form of [VenueReview].
class VenueReviewModel extends VenueReview {
  const VenueReviewModel({
    required super.author,
    required super.rating,
    required super.comment,
    required super.date,
  });

  factory VenueReviewModel.fromJson(Map<String, Object?> json) =>
      VenueReviewModel(
        author: json['author']! as String,
        rating: json['rating']! as int,
        comment: json['comment']! as String,
        date: DateTime.parse(json['date']! as String),
      );
}
