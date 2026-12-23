import 'package:flutter/material.dart';

/// A two-thumb slider that shows the chosen ends above it.
class FilterRange extends StatelessWidget {
  const FilterRange({
    required this.values,
    required this.max,
    required this.divisions,
    required this.onChanged,
    super.key,
  });

  final RangeValues values;
  final double max;
  final int divisions;
  final ValueChanged<RangeValues> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = RangeLabels(
      '${values.start.round()}',
      '${values.end.round()}',
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(labels.start, style: theme.textTheme.labelMedium),
            Text(labels.end, style: theme.textTheme.labelMedium),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: theme.colorScheme.secondary,
            thumbColor: theme.colorScheme.secondary,
          ),
          child: RangeSlider(
            values: values,
            max: max,
            divisions: divisions,
            labels: labels,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
