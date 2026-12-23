import 'package:intl/intl.dart';

abstract final class Formatters {
  static String date(DateTime date, {String pattern = 'dd MMM yyyy'}) =>
      DateFormat(pattern).format(date);

  static String currency(double amount) =>
      NumberFormat.currency(locale: 'en_US', symbol: r'$').format(amount);

  /// Formats 10-digit (and 11-digit) numbers; others are returned unchanged.
  static String phoneNumber(String number) {
    final areaLength = switch (number.length) {
      10 => 3,
      11 => 4,
      _ => null,
    };
    if (areaLength == null) return number;

    final area = number.substring(0, areaLength);
    final prefix = number.substring(areaLength, areaLength + 3);
    final line = number.substring(areaLength + 3);
    return '($area) $prefix-$line';
  }

  /// "5 minutes ago" for recent dates, the full date for old or future ones.
  static String relativeTime(DateTime date, {DateTime? now}) {
    final elapsed = (now ?? DateTime.now()).difference(date);
    if (elapsed.isNegative || elapsed.inDays >= 30) {
      return Formatters.date(date, pattern: 'dd MMMM yyyy');
    }

    final (amount, unit) = switch (elapsed) {
      Duration(inMinutes: < 1) => (elapsed.inSeconds, 'second'),
      Duration(inHours: < 1) => (elapsed.inMinutes, 'minute'),
      Duration(inDays: < 1) => (elapsed.inHours, 'hour'),
      _ => (elapsed.inDays, 'day'),
    };
    return '$amount $unit${amount == 1 ? '' : 's'} ago';
  }
}
