import '../../domain/entities/event_service.dart';

/// JSON form of [EventService].
class EventServiceModel extends EventService {
  const EventServiceModel({
    required super.id,
    required super.name,
    required super.image,
  });

  factory EventServiceModel.fromJson(Map<String, Object?> json) =>
      EventServiceModel(
        id: json['id']! as String,
        name: json['name']! as String,
        image: json['image']! as String,
      );
}
