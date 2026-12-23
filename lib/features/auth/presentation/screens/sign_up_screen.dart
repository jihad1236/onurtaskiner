import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/auth_action_controller.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/error_snack_bar.dart';
import '../widgets/filled_form_button.dart';
import '../widgets/password_field.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({
    required this.onBack,
    required this.onSignedUp,
    super.key,
  });

  final VoidCallback onBack;

  /// Receives the phone number the confirmation code was sent to.
  final ValueChanged<String> onSignedUp;

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _retype = TextEditingController();

  List<TextEditingController> get _fields => [
    _name,
    _phone,
    _email,
    _password,
    _retype,
  ];

  @override
  void dispose() {
    for (final field in _fields) {
      field.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(authActionProvider(AuthAction.signUp).notifier)
        .run(
          () => ref.read(signUpUseCaseProvider)(
            name: _name.text,
            phone: _phone.text,
            email: _email.text,
            password: _password.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final provider = authActionProvider(AuthAction.signUp);
    final state = ref.watch(provider);

    ref.listen(provider, (_, next) {
      if (next.isLoading) return;
      if (next.hasError) return showFailure(context, next.error);
      if (next.value ?? false) widget.onSignedUp(_phone.text.trim());
    });

    return AuthScaffold(
      title: AppStrings.signUp,
      onBack: widget.onBack,
      formKey: _formKey,
      children: [
        AppTextField(
          label: AppStrings.name,
          hint: AppStrings.fullNameHint,
          controller: _name,
          autofillHints: const [AutofillHints.name],
          validator: (value) => Validators.required(value, AppStrings.name),
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: AppStrings.phoneNumberLabel,
          hint: AppStrings.phoneHint,
          controller: _phone,
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
          validator: Validators.phoneNumber,
        ),
        SizedBox(height: 16.h),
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
          autofillHints: const [AutofillHints.newPassword],
          validator: Validators.newPassword,
        ),
        SizedBox(height: 16.h),
        PasswordField(
          label: AppStrings.retypePassword,
          controller: _retype,
          autofillHints: const [AutofillHints.newPassword],
          validator: (value) =>
              value == _password.text ? null : AppStrings.passwordsDoNotMatch,
        ),
        SizedBox(height: 24.h),
        FilledFormButton(
          label: AppStrings.signUp,
          fields: _fields,
          isLoading: state.isLoading,
          onPressed: _submit,
        ),
      ],
    );
  }
}
