import '../../domain/entities/owner_booking.dart';

/// JSON form of [OwnerBooking].
class OwnerBookingModel extends OwnerBooking {
  const OwnerBookingModel({
    required super.id,
    required super.title,
    required super.venueId,
    required super.venueName,
    required super.city,
    required super.date,
    required super.timeRange,
    required super.organizer,
    required super.guests,
    required super.eventType,
    required super.status,
    super.image,
    super.price,
    super.services,
    super.decorations,
  });

  factory OwnerBookingModel.fromJson(Map<String, Object?> json) =>
      OwnerBookingModel(
        id: json['id']! as String,
        title: json['title']! as String,
        venueId: json['venueId']! as String,
        venueName: json['venueName']! as String,
        city: json['city']! as String,
        date: DateTime.parse(json['date']! as String),
        timeRange: json['timeRange']! as String,
        organizer: json['organizer']! as String,
        guests: json['guests']! as int,
        eventType: json['eventType']! as String,
        status: OwnerBookingStatus.values.byName(json['status']! as String),
        image: json['image'] as String?,
        price: json['price'] as int?,
        services: (json['services']! as List).cast<String>(),
        decorations: (json['decorations']! as Map).cast<String, String>(),
      );
}
