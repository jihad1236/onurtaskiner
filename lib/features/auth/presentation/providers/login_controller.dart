import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/user.dart';
import 'auth_providers.dart';

/// State of the login form: idle (`null`), loading, a [User] or a failure.
final loginControllerProvider =
    AsyncNotifierProvider.autoDispose<LoginController, User?>(
      LoginController.new,
    );

class LoginController extends AsyncNotifier<User?> {
  @override
  User? build() => null;

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await ref.read(loginUseCaseProvider)(
      email: email,
      password: password,
    );
    if (!ref.mounted) return;

    state = switch (result) {
      Ok(:final value) => AsyncData(value),
      Err(:final failure) => AsyncError(failure, StackTrace.current),
    };
  }
}
