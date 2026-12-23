import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/select_field.dart';
import '../../domain/entities/venue_filter.dart';
import '../models/venue_filter_ui.dart';
import 'filter_date_box.dart';
import 'filter_range.dart';
import 'filter_section.dart';

/// Every control of the filter screen. Reports each change as a new filter.
class VenueFilterForm extends StatelessWidget {
  const VenueFilterForm({
    required this.filter,
    required this.onChanged,
    super.key,
  });

  final VenueFilter filter;
  final ValueChanged<VenueFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilterSection(
          icon: AppAssets.iconLocation,
          title: AppStrings.location,
          child: Row(
            children: [
              Expanded(
                child: SelectField<String>(
                  value: filter.city,
                  hint: AppStrings.city,
                  options: filterCities,
                  labelOf: (city) => city,
                  onChanged: (city) =>
                      onChanged(filter.copyWith(city: () => city)),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: SelectField<String>(
                  value: filter.area,
                  hint: AppStrings.area,
                  options: filterAreas,
                  labelOf: (area) => area,
                  onChanged: (area) =>
                      onChanged(filter.copyWith(area: () => area)),
                ),
              ),
            ],
          ),
        ),
        FilterSection(
          icon: AppAssets.iconCalendar,
          title: AppStrings.dateAndAvailability,
          child: Row(
            children: [
              Expanded(
                child: FilterDateBox(
                  label: AppStrings.startDate,
                  value: filter.startDate,
                  onPicked: (date) =>
                      onChanged(filter.copyWith(startDate: () => date)),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: FilterDateBox(
                  label: AppStrings.endDate,
                  value: filter.endDate,
                  onPicked: (date) =>
                      onChanged(filter.copyWith(endDate: () => date)),
                ),
              ),
            ],
          ),
        ),
        FilterSection(
          icon: AppAssets.iconCapacity,
          title: AppStrings.capacity,
          child: FilterRange(
            values: RangeValues(
              filter.minCapacity.toDouble(),
              filter.maxCapacity.toDouble(),
            ),
            max: VenueFilter.capacityLimit.toDouble(),
            divisions: 20,
            onChanged: (values) => onChanged(
              filter.copyWith(
                minCapacity: values.start.round(),
                maxCapacity: values.end.round(),
              ),
            ),
          ),
        ),
        FilterSection(
          icon: AppAssets.iconDollar,
          title: AppStrings.priceRange,
          child: FilterRange(
            values: RangeValues(
              filter.minPrice.toDouble(),
              filter.maxPrice.toDouble(),
            ),
            max: VenueFilter.priceLimit.toDouble(),
            divisions: 20,
            onChanged: (values) => onChanged(
              filter.copyWith(
                minPrice: values.start.round(),
                maxPrice: values.end.round(),
              ),
            ),
          ),
        ),
        FilterSection(
          icon: AppAssets.iconVenueType,
          title: AppStrings.venueType,
          child: SelectField<VenueType>(
            value: filter.type,
            hint: AppStrings.anyOption,
            options: VenueType.values,
            labelOf: (type) => type.label,
            onChanged: (type) => onChanged(filter.copyWith(type: () => type)),
          ),
        ),
        FilterSection(
          icon: AppAssets.iconBookingType,
          title: AppStrings.bookingType,
          child: Wrap(
            spacing: 8.w,
            children: [
              for (final type in BookingType.values)
                ChoiceChip(
                  label: Text(type.label),
                  selected: filter.bookingType == type,
                  onSelected: (selected) => onChanged(
                    filter.copyWith(bookingType: () => selected ? type : null),
                  ),
                ),
            ],
          ),
        ),
        FilterSection(
          icon: AppAssets.iconRatings,
          title: AppStrings.ratingsAndReviews,
          child: Row(
            children: [
              Icon(Icons.star, size: 18.r, color: AppColors.secondary),
              SizedBox(width: 4.w),
              Text(
                filter.minRating.toStringAsFixed(1),
                style: theme.textTheme.bodyMedium,
              ),
              Expanded(
                child: Slider(
                  value: filter.minRating,
                  max: 5,
                  divisions: 10,
                  activeColor: gold,
                  onChanged: (rating) =>
                      onChanged(filter.copyWith(minRating: rating)),
                ),
              ),
            ],
          ),
        ),
        CheckboxListTile(
          value: filter.verifiedOnly,
          onChanged: (checked) =>
              onChanged(filter.copyWith(verifiedOnly: checked ?? false)),
          title: Text(AppStrings.verified, style: theme.textTheme.bodyLarge),
          activeColor: gold,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
