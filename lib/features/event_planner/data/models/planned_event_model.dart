import '../../domain/entities/planned_event.dart';

/// JSON form of [PlannedEvent].
class PlannedEventModel extends PlannedEvent {
  const PlannedEventModel({
    required super.id,
    required super.venueId,
    required super.title,
    required super.subtitle,
    required super.image,
    required super.date,
    required super.city,
    super.status,
    super.isVerified,
  });

  factory PlannedEventModel.fromJson(Map<String, Object?> json) =>
      PlannedEventModel(
        id: json['id']! as String,
        venueId: json['venueId']! as String,
        title: json['title']! as String,
        subtitle: json['subtitle']! as String,
        image: json['image']! as String,
        date: DateTime.parse(json['date']! as String),
        city: json['city']! as String,
        status: EventStatus.values.asNameMap()[json['status']],
        isVerified: json['isVerified'] as bool? ?? false,
      );
}
