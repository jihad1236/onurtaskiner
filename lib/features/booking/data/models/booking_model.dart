import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_status.dart';

abstract final class BookingModel {
  static Booking fromJson(Map<String, Object?> json) => Booking(
    id: json['id']! as String,
    title: json['title']! as String,
    venueName: json['venueName']! as String,
    city: json['city']! as String,
    date: DateTime.parse(json['date']! as String),
    totalCost: json['totalCost']! as int,
    status: BookingStatus.values.byName(json['status']! as String),
  );
}
