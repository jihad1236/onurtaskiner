import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';

/// Bottom navigation tabs, in display order.
enum ShellTab {
  home(AppStrings.navHome, AppAssets.iconHome),
  checklist(AppStrings.navChecklist, AppAssets.iconChecklist),
  booking(AppStrings.navBooking, AppAssets.iconCalendar),
  chat(AppStrings.navChat, AppAssets.iconChat),
  profile(AppStrings.navProfile, AppAssets.iconAccount);

  const ShellTab(this.label, this.icon);

  final String label;
  final String icon;
}
