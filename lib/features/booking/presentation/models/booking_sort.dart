import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/booking.dart';

enum BookingSort {
  date(AppStrings.sortDate),
  cost(AppStrings.sortCost),
  name(AppStrings.sortName);

  const BookingSort(this.label);

  final String label;

  List<Booking> apply(List<Booking> bookings) => [...bookings]
    ..sort(
      (a, b) => switch (this) {
        BookingSort.date => a.date.compareTo(b.date),
        BookingSort.cost => b.totalCost.compareTo(a.totalCost),
        BookingSort.name => a.title.compareTo(b.title),
      },
    );
}
