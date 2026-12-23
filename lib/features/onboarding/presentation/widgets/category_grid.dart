import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/event_category.dart';
import '../models/event_category_ui.dart';
import 'category_tile.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    required this.selected,
    required this.onToggle,
    super.key,
  });

  static const _columns = 3;

  final Set<EventCategory> selected;
  final ValueChanged<EventCategory> onToggle;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Wrap(
        runSpacing: 16.h,
        children: [
          for (final category in EventCategory.values)
            SizedBox(
              width: constraints.maxWidth / _columns,
              child: CategoryTile(
                label: category.label,
                image: category.image,
                isSelected: selected.contains(category),
                onTap: () => onToggle(category),
              ),
            ),
        ],
      ),
    );
  }
}
