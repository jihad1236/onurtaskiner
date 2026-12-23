import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/recent_search.dart';

class RecentSearchTile extends StatelessWidget {
  const RecentSearchTile({required this.search, super.key});

  final RecentSearch search;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const AppIcon(AppAssets.iconClock),
      title: Text(search.venueName, style: textTheme.bodyLarge),
      subtitle: Text(search.city, style: textTheme.bodySmall),
    );
  }
}
