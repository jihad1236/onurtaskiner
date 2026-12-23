import 'venue.dart';

/// The facts of one venue that the comparison table lines up.
class VenueComparison {
  const VenueComparison({
    required this.venue,
    required this.pricing,
    required this.catering,
    required this.parking,
    required this.availability,
    required this.extraServices,
  });

  final Venue venue;
  final String pricing;
  final String catering;
  final String parking;
  final String availability;
  final String extraServices;
}
