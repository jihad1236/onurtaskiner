import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

extension BackNavigation on BuildContext {
  /// A deep link may have nothing to pop, so fall back to a known screen.
  void back([String fallback = AppRoutes.home]) =>
      canPop() ? pop() : go(fallback);
}
