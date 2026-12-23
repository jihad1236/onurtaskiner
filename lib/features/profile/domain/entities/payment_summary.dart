import 'payment_transaction.dart';

class PaymentSummary {
  const PaymentSummary({
    required this.totalRevenue,
    required this.trendPercent,
    required this.thisMonth,
    required this.withdrawable,
    required this.transactions,
  });

  final double totalRevenue;
  final double trendPercent;
  final double thisMonth;
  final double withdrawable;
  final List<PaymentTransaction> transactions;
}
