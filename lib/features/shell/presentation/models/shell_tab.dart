import 'package:flutter/widgets.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import 'nav_tab.dart';

/// Bottom navigation tabs, in display order.
enum ShellTab implements NavTab {
  home(AppStrings.navHome, AppAssets.iconHome),
  checklist(AppStrings.navChecklist, AppAssets.iconChecklist),
  booking(AppStrings.navBooking, AppAssets.iconCalendar),
  chat(AppStrings.navChat, AppAssets.iconChat),
  profile(AppStrings.navProfile, AppAssets.iconAccount);

  const ShellTab(this.label, this.icon);

  @override
  final String label;
  @override
  final String icon;

  @override
  IconData? get symbol => null;
}
