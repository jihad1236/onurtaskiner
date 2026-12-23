import 'guest_status.dart';

class Guest {
  const Guest({
    required this.id,
    required this.name,
    required this.address,
    required this.status,
  });

  final String id;
  final String name;
  final String address;
  final GuestStatus status;
}
