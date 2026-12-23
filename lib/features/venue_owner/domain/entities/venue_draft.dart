/// What the venue form collects. [id] is `null` for a new venue.
class VenueDraft {
  const VenueDraft({
    required this.name,
    required this.location,
    required this.guests,
    this.id,
    this.coverImage,
    this.planImage,
    this.amenities = const {},
    this.decorations = const {},
  });

  final String? id;
  final String name;
  final String location;
  final int guests;
  final String? coverImage;
  final String? planImage;
  final Set<String> amenities;
  final Map<String, Set<String>> decorations;
}
