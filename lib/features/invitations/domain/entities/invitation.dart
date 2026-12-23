class Invitation {
  const Invitation({
    required this.eventId,
    required this.subject,
    required this.message,
    this.photoPath,
  });

  final String eventId;
  final String subject;
  final String message;

  /// A file the user picked. `null` shows the sample picture.
  final String? photoPath;
}
