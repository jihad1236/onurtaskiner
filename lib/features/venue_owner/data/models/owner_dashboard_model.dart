import '../../domain/entities/owner_dashboard.dart';
import '../../domain/entities/owner_revenue.dart';
import '../../domain/entities/owner_review.dart';

/// JSON form of [OwnerDashboard].
class OwnerDashboardModel extends OwnerDashboard {
  const OwnerDashboardModel({
    required super.revenue,
    required super.reviews,
    required super.hasPaymentDetails,
  });

  factory OwnerDashboardModel.fromJson(Map<String, Object?> json) =>
      OwnerDashboardModel(
        revenue: OwnerRevenue(
          total: json['total']! as int,
          thisMonth: json['thisMonth']! as int,
          pendingBookings: json['pendingBookings']! as int,
          trendPercent: (json['trendPercent']! as num).toDouble(),
        ),
        hasPaymentDetails: json['hasPaymentDetails']! as bool,
        reviews: [
          for (final review
              in (json['reviews']! as List).cast<Map<String, Object?>>())
            OwnerReview(
              venueId: review['venueId']! as String,
              author: review['author']! as String,
              avatar: review['avatar'] as String?,
              rating: review['rating']! as int,
              date: DateTime.parse(review['date']! as String),
              comment: review['comment']! as String,
            ),
        ],
      );
}
