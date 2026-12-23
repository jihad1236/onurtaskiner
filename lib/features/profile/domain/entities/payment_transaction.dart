class PaymentTransaction {
  const PaymentTransaction({
    required this.id,
    required this.title,
    required this.source,
    required this.amount,
    required this.date,
  });

  final String id;
  final String title;
  final String source;
  final double amount;
  final DateTime date;
}
