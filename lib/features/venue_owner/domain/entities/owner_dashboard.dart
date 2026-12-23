import 'owner_revenue.dart';
import 'owner_review.dart';

/// What the overview shows besides venues and bookings.
class OwnerDashboard {
  const OwnerDashboard({
    required this.revenue,
    required this.reviews,
    required this.hasPaymentDetails,
  });

  final OwnerRevenue revenue;
  final List<OwnerReview> reviews;
  final bool hasPaymentDetails;
}
