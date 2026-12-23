enum EventStatus { confirmed, inProgress }

/// An event shown in a list: booked, or recently viewed.
class PlannedEvent {
  const PlannedEvent({
    required this.id,
    required this.venueId,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.date,
    required this.city,
    this.status,
    this.isVerified = false,
  });

  final String id;
  final String venueId;
  final String title;
  final String subtitle;
  final String image;
  final DateTime date;
  final String city;
  final EventStatus? status;
  final bool isVerified;
}
