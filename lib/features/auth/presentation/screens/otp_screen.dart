import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../providers/auth_action_controller.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/error_snack_bar.dart';
import '../widgets/otp_input.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({
    required this.recipient,
    required this.onVerified,
    this.onBack,
    super.key,
  });

  /// The email address or phone number the code was sent to.
  final String recipient;

  /// Receives the accepted code, which a password reset needs again.
  final ValueChanged<String> onVerified;
  final VoidCallback? onBack;

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  /// Keeps enough of the recipient to recognise it, and hides the rest.
  String get _masked {
    final value = widget.recipient;
    final at = value.indexOf('@');
    if (at >= 0) return '***${value.substring(at > 4 ? at - 4 : 0)}';
    return value.length <= 4 ? value : '${value.substring(0, 4)}****';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final verify = authActionProvider(AuthAction.verifyOtp);
    final resend = authActionProvider(AuthAction.resendOtp);
    final verifying = ref.watch(verify).isLoading;
    final resending = ref.watch(resend).isLoading;

    ref.listen(verify, (_, next) {
      if (next.isLoading) return;
      if (next.hasError) return showFailure(context, next.error);
      if (next.value ?? false) widget.onVerified(_code.text);
    });
    ref.listen(resend, (_, next) {
      if (next.isLoading) return;
      if (next.hasError) return showFailure(context, next.error);
      if (next.value ?? false) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text(AppStrings.codeResent)));
      }
    });

    return AuthScaffold(
      title: '',
      onBack: widget.onBack,
      children: [
        Text(
          AppStrings.otpTitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),
        SizedBox(height: 24.h),
        OtpInput(controller: _code),
        SizedBox(height: 16.h),
        Text(
          '${widget.recipient.contains('@') ? AppStrings.otpSentToEmail : AppStrings.otpSentToPhone} '
          '$_masked',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        TextButton(
          onPressed: resending
              ? null
              : () => ref
                    .read(resend.notifier)
                    .run(
                      () =>
                          ref.read(resendOtpUseCaseProvider)(widget.recipient),
                    ),
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.onSurface,
          ),
          child: const Text(AppStrings.resendCode),
        ),
        SizedBox(height: 16.h),
        ListenableBuilder(
          listenable: _code,
          builder: (context, _) => AppButton(
            label: AppStrings.continueLabel,
            isLoading: verifying,
            onPressed: _code.text.length < OtpInput.length
                ? null
                : () => ref
                      .read(verify.notifier)
                      .run(
                        () => ref.read(verifyOtpUseCaseProvider)(
                          recipient: widget.recipient,
                          code: _code.text,
                        ),
                      ),
          ),
        ),
      ],
    );
  }
}
