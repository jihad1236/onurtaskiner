import '../../domain/entities/booking_request.dart';
import '../../domain/entities/provider_booking.dart';
import 'service_provider_model.dart';

/// JSON form of [ProviderBooking].
class ProviderBookingModel extends ProviderBooking {
  const ProviderBookingModel({
    required super.id,
    required super.provider,
    required super.request,
    required super.price,
    required super.totalCost,
    required super.paid,
    required super.status,
  });

  factory ProviderBookingModel.fromJson(Map<String, Object?> json) {
    final provider = ServiceProviderModel.fromJson(
      json['provider']! as Map<String, Object?>,
    );
    final request = json['request']! as Map<String, Object?>;

    return ProviderBookingModel(
      id: json['id']! as String,
      provider: provider,
      request: BookingRequest(
        providerId: provider.id,
        eventName: request['eventName']! as String,
        plannerName: request['plannerName']! as String,
        venue: request['venue']! as String,
        location: request['location']! as String,
        startsAt: DateTime.parse(request['startsAt']! as String),
        endsAt: DateTime.parse(request['endsAt']! as String),
        guests: request['guests']! as int,
        eventType: request['eventType']! as String,
      ),
      price: (json['price']! as num).toDouble(),
      totalCost: (json['totalCost']! as num).toDouble(),
      paid: (json['paid']! as num).toDouble(),
      status: ProviderBookingStatus.values.byName(json['status']! as String),
    );
  }
}
