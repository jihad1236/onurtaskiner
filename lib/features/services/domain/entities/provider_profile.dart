import 'portfolio_work.dart';
import 'provider_review.dart';
import 'service_provider.dart';

class ProviderProfile {
  const ProviderProfile({
    required this.provider,
    required this.coverImage,
    required this.works,
    required this.reviews,
    required this.reviewCount,
    required this.starShares,
    required this.bookedDays,
  });

  final ServiceProvider provider;
  final String coverImage;
  final List<PortfolioWork> works;
  final List<ProviderReview> reviews;

  /// All ratings, including those without a written review.
  final int reviewCount;

  /// Share of 5, 4, 3, 2 and 1 star ratings, each from 0 to 1.
  final List<double> starShares;

  /// Dates with no time of day.
  final Set<DateTime> bookedDays;
}
