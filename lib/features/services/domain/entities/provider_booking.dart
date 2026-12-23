import 'booking_request.dart';
import 'service_provider.dart';

/// In the order a booking moves through them.
enum ProviderBookingStatus { requested, accepted, confirmed, completed }

class ProviderBooking {
  const ProviderBooking({
    required this.id,
    required this.provider,
    required this.request,
    required this.price,
    required this.totalCost,
    required this.paid,
    required this.status,
  });

  static const depositRate = 0.1;

  final String id;
  final ServiceProvider provider;
  final BookingRequest request;

  /// The provider's own fee.
  final double price;

  /// The whole booking, which the deposit is worked out from.
  final double totalCost;
  final double paid;
  final ProviderBookingStatus status;

  double get deposit => totalCost * depositRate;

  double get due => totalCost - (paid > 0 ? paid : deposit);

  bool get canPay =>
      status == ProviderBookingStatus.accepted ||
      (status == ProviderBookingStatus.confirmed && paid < totalCost);
}
