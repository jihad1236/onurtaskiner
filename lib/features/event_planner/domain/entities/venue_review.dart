class VenueReview {
  const VenueReview({
    required this.author,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String author;
  final int rating;
  final String comment;
  final DateTime date;
}
