import 'package:flutter_tamplate/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formats a 10-digit phone number', () {
    expect(Formatters.phoneNumber('1234567890'), '(123) 456-7890');
    expect(Formatters.phoneNumber('12345'), '12345');
  });

  test('describes elapsed time', () {
    final now = DateTime(2026, 6, 15, 12);
    String ago(Duration elapsed) =>
        Formatters.relativeTime(now.subtract(elapsed), now: now);

    expect(ago(const Duration(minutes: 1)), '1 minute ago');
    expect(ago(const Duration(hours: 3)), '3 hours ago');
    expect(ago(const Duration(days: 45)), '01 May 2026');
  });
}
