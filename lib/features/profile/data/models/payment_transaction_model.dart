import '../../domain/entities/payment_transaction.dart';

class PaymentTransactionModel extends PaymentTransaction {
  PaymentTransactionModel.fromJson(Map<String, Object?> json)
    : super(
        id: json['id']! as String,
        title: json['title']! as String,
        source: json['source']! as String,
        amount: (json['amount']! as num).toDouble(),
        date: DateTime.parse(json['date']! as String),
      );
}
