import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import 'nav_tab.dart';

/// The venue owner's tabs, in display order.
enum OwnerTab implements NavTab {
  overview(AppStrings.navOverview, symbol: Icons.grid_view_outlined),
  venue(AppStrings.navVenue, icon: AppAssets.iconVenueType),
  booking(AppStrings.navBooking, icon: AppAssets.iconCalendar),
  chat(AppStrings.navChat, icon: AppAssets.iconChat),
  team(AppStrings.navTeam, symbol: Icons.groups_outlined);

  const OwnerTab(this.label, {this.icon, this.symbol});

  @override
  final String label;
  @override
  final String? icon;
  @override
  final IconData? symbol;
}
