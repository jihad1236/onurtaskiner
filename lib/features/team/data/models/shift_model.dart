import '../../domain/entities/shift.dart';

/// JSON form of [Shift].
class ShiftModel extends Shift {
  const ShiftModel({
    required super.id,
    required super.venueId,
    required super.name,
    required super.startMinute,
    required super.endMinute,
    required super.dates,
    super.memberIds,
  });

  factory ShiftModel.fromJson(Map<String, Object?> json) => ShiftModel(
    id: json['id']! as String,
    venueId: json['venueId']! as String,
    name: json['name']! as String,
    startMinute: json['startMinute']! as int,
    endMinute: json['endMinute']! as int,
    dates: {
      for (final date in (json['dates']! as List).cast<String>())
        DateTime.parse(date),
    },
    memberIds: {...(json['memberIds']! as List).cast<String>()},
  );
}
