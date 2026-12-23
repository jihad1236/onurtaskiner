class ProviderReview {
  const ProviderReview({
    required this.author,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String author;

  /// 1 to 5 stars.
  final int rating;
  final String comment;
  final DateTime date;
}
