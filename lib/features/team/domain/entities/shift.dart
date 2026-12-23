class Shift {
  const Shift({
    required this.id,
    required this.venueId,
    required this.name,
    required this.startMinute,
    required this.endMinute,
    required this.dates,
    this.memberIds = const {},
  });

  /// Empty for a shift that has not been saved yet.
  final String id;
  final String venueId;
  final String name;

  /// Minutes after midnight.
  final int startMinute;
  final int endMinute;

  /// The days worked, with no time of day.
  final Set<DateTime> dates;
  final Set<String> memberIds;

  /// A shift that ends before it starts runs past midnight.
  int get durationMinutes => (endMinute - startMinute) % (24 * 60);
}
