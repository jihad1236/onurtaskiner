import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/result.dart';

/// Each action has its own state, so a screen under another one on the
/// navigation stack does not react to the top screen's result.
enum AuthAction { signUp, verifyOtp, resendOtp, forgotPassword, resetPassword }

/// Progress of one request: `false` until it succeeds, then `true`.
final authActionProvider = AsyncNotifierProvider.autoDispose
    .family<AuthActionController, bool, AuthAction>(AuthActionController.new);

class AuthActionController extends AsyncNotifier<bool> {
  AuthActionController(this.action);

  final AuthAction action;

  @override
  bool build() => false;

  Future<void> run(Future<Result<void>> Function() request) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await request();
    if (!ref.mounted) return;

    state = switch (result) {
      Ok() => const AsyncData(true),
      Err(:final failure) => AsyncError(failure, StackTrace.current),
    };
  }
}
