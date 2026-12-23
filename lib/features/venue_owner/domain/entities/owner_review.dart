class OwnerReview {
  const OwnerReview({
    required this.venueId,
    required this.author,
    required this.rating,
    required this.date,
    required this.comment,
    this.avatar,
  });

  final String venueId;
  final String author;
  final int rating;
  final DateTime date;
  final String comment;
  final String? avatar;
}
