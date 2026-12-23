import '../../domain/entities/guest.dart';
import '../../domain/entities/guest_status.dart';

abstract final class GuestModel {
  static Guest fromJson(Map<String, Object?> json) => Guest(
    id: json['id']! as String,
    name: json['name']! as String,
    address: json['address']! as String,
    status: GuestStatus.values.byName(json['status']! as String),
  );
}
