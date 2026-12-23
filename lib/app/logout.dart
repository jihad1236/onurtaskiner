import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/providers/auth_providers.dart';
import 'router/app_routes.dart';

Future<void> logout(BuildContext context, WidgetRef ref) async {
  await ref.read(logoutUseCaseProvider)();
  if (context.mounted) context.go(AppRoutes.login);
}
