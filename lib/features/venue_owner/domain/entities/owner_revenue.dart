/// Earnings in whole dollars.
class OwnerRevenue {
  const OwnerRevenue({
    required this.total,
    required this.thisMonth,
    required this.pendingBookings,
    required this.trendPercent,
  });

  final int total;
  final int thisMonth;
  final int pendingBookings;
  final double trendPercent;
}
