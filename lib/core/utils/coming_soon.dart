import 'package:flutter/material.dart';

import '../constants/app_strings.dart';

/// For actions that are in the design but not built yet.
void showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(const SnackBar(content: Text(AppStrings.comingSoon)));
}
