import 'venue.dart';
import 'venue_review.dart';

class VenueDetails {
  const VenueDetails({required this.venue, required this.reviews});

  final Venue venue;
  final List<VenueReview> reviews;
}
