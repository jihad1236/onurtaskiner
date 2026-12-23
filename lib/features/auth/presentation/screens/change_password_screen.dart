import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/validators.dart';
import '../providers/auth_action_controller.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/error_snack_bar.dart';
import '../widgets/filled_form_button.dart';
import '../widgets/password_field.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({
    required this.recipient,
    required this.code,
    required this.onBack,
    required this.onChanged,
    super.key,
  });

  final String recipient;

  /// The verification code already accepted by the server.
  final String code;
  final VoidCallback onBack;
  final VoidCallback onChanged;

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(authActionProvider(AuthAction.resetPassword).notifier)
        .run(
          () => ref.read(resetPasswordUseCaseProvider)(
            recipient: widget.recipient,
            code: widget.code,
            password: _password.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final provider = authActionProvider(AuthAction.resetPassword);
    final state = ref.watch(provider);

    ref.listen(provider, (_, next) {
      if (next.isLoading) return;
      if (next.hasError) return showFailure(context, next.error);
      if (next.value ?? false) widget.onChanged();
    });

    return AuthScaffold(
      title: AppStrings.changedPasswordTitle,
      onBack: widget.onBack,
      formKey: _formKey,
      children: [
        Text(
          AppStrings.enterVerificationCode,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        SizedBox(height: 16.h),
        PasswordField(
          label: AppStrings.newPasswordLabel,
          controller: _password,
          autofillHints: const [AutofillHints.newPassword],
          validator: Validators.newPassword,
        ),
        SizedBox(height: 16.h),
        PasswordField(
          label: AppStrings.confirmPassword,
          controller: _confirm,
          autofillHints: const [AutofillHints.newPassword],
          validator: (value) =>
              value == _password.text ? null : AppStrings.passwordsDoNotMatch,
          onSubmitted: (_) => _submit(),
        ),
        SizedBox(height: 32.h),
        FilledFormButton(
          label: AppStrings.changePassword,
          fields: [_password, _confirm],
          isLoading: state.isLoading,
          onPressed: _submit,
        ),
      ],
    );
  }
}
