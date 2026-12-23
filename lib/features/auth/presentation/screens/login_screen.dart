import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/login_controller.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_switch_prompt.dart';
import '../widgets/filled_form_button.dart';
import '../widgets/password_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({
    required this.onLoggedIn,
    this.onSignUp,
    this.onForgotPassword,
    this.onBack,
    this.onSkip,
    super.key,
  });

  final VoidCallback onLoggedIn;
  final VoidCallback? onSignUp;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onBack;

  /// Continues without an account. `null` hides the link.
  final VoidCallback? onSkip;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(loginControllerProvider.notifier)
        .submit(email: _email.text, password: _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginControllerProvider);
    final theme = Theme.of(context);
    void comingSoon() => showComingSoon(context);

    ref.listen(loginControllerProvider, (_, next) {
      if (!next.isLoading && !next.hasError && next.value != null) {
        widget.onLoggedIn();
      }
    });

    return AuthScaffold(
      title: AppStrings.logIn,
      onBack: widget.onBack,
      formKey: _formKey,
      children: [
        AppTextField(
          label: AppStrings.email,
          hint: AppStrings.emailHint,
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          validator: Validators.email,
        ),
        SizedBox(height: 16.h),
        PasswordField(
          label: AppStrings.password,
          controller: _password,
          validator: (value) => Validators.required(value, AppStrings.password),
          onSubmitted: (_) => _submit(),
        ),
        if (!state.isLoading && state.error is Failure) ...[
          SizedBox(height: 8.h),
          Text(
            (state.error! as Failure).message,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ],
        SizedBox(height: 24.h),
        FilledFormButton(
          label: AppStrings.logIn,
          fields: [_email, _password],
          isLoading: state.isLoading,
          onPressed: _submit,
        ),
        TextButton(
          onPressed: widget.onForgotPassword ?? comingSoon,
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.onSurface,
          ),
          child: const Text(AppStrings.forgotPasswordLink),
        ),
        if (widget.onSkip != null)
          TextButton(
            onPressed: widget.onSkip,
            child: const Text(AppStrings.skipForNow),
          ),
        SizedBox(height: 120.h),
        AuthSwitchPrompt(
          question: AppStrings.noAccount,
          action: AppStrings.signUp,
          onPressed: widget.onSignUp ?? comingSoon,
        ),
      ],
    );
  }
}
