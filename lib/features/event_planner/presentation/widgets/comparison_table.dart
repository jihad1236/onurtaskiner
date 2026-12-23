import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/venue_comparison.dart';
import 'comparison_cell.dart';

/// One column per venue; scrolls sideways when they do not fit.
class ComparisonTable extends StatelessWidget {
  const ComparisonTable({
    required this.venues,
    required this.onRemove,
    super.key,
  });

  final List<VenueComparison> venues;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = <(String, String Function(VenueComparison))>[
      (AppStrings.location, (item) => item.venue.city),
      (AppStrings.capacity, (item) => '${item.venue.capacity}'),
      (AppStrings.pricingAndPackages, (item) => item.pricing),
      (AppStrings.cateringOptions, (item) => item.catering),
      (AppStrings.parkingSpace, (item) => item.parking),
      (AppStrings.review, (item) => '${item.venue.rating}/5'),
      (AppStrings.availability, (item) => item.availability),
      (AppStrings.extraServices, (item) => item.extraServices),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.r),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Table(
          border: TableBorder.all(color: theme.colorScheme.outline),
          defaultColumnWidth: FixedColumnWidth(150.w),
          columnWidths: {0: FixedColumnWidth(120.w)},
          children: [
            TableRow(
              children: [
                const SizedBox.shrink(),
                for (final item in venues)
                  ComparisonCell(item.venue.name, isHeading: true),
              ],
            ),
            TableRow(
              children: [
                const SizedBox.shrink(),
                for (final item in venues)
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Image.asset(
                        item.venue.image,
                        height: 90.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      IconButton.filled(
                        onPressed: () => onRemove(item.venue.id),
                        tooltip: AppStrings.removeFromCompare,
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(Icons.close, size: 14),
                      ),
                    ],
                  ),
              ],
            ),
            for (final (label, valueOf) in rows)
              TableRow(
                children: [
                  ComparisonCell(label, isHeading: true),
                  for (final item in venues) ComparisonCell(valueOf(item)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
