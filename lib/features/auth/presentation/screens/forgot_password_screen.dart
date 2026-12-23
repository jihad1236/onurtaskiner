import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/auth_action_controller.dart';
import '../providers/auth_providers.dart';
import '../providers/reset_channel.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/error_snack_bar.dart';
import '../widgets/filled_form_button.dart';
import '../widgets/reset_channel_toggle.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({
    required this.onBack,
    required this.onCodeSent,
    super.key,
  });

  final VoidCallback onBack;

  /// Receives the email address or phone number the code was sent to.
  final ValueChanged<String> onCodeSent;

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _recipient = TextEditingController();

  @override
  void dispose() {
    _recipient.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(authActionProvider(AuthAction.forgotPassword).notifier)
        .run(
          () => ref.read(requestPasswordResetUseCaseProvider)(_recipient.text),
        );
  }

  @override
  Widget build(BuildContext context) {
    final provider = authActionProvider(AuthAction.forgotPassword);
    final state = ref.watch(provider);
    final channel = ref.watch(resetChannelProvider);
    final isEmail = channel == ResetChannel.email;

    ref.listen(provider, (_, next) {
      if (next.isLoading) return;
      if (next.hasError) return showFailure(context, next.error);
      if (next.value ?? false) widget.onCodeSent(_recipient.text.trim());
    });

    return AuthScaffold(
      title: AppStrings.forgotPasswordTitle,
      onBack: widget.onBack,
      formKey: _formKey,
      children: [
        Text(
          AppStrings.forgotPasswordBody,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        SizedBox(height: 16.h),
        ResetChannelToggle(
          selected: channel,
          onSelected: (selected) {
            _recipient.clear();
            ref.read(resetChannelProvider.notifier).select(selected);
          },
        ),
        SizedBox(height: 24.h),
        AppTextField(
          label: isEmail ? AppStrings.email : AppStrings.phone,
          hint: isEmail ? AppStrings.emailHint : AppStrings.phoneHint,
          controller: _recipient,
          keyboardType: isEmail
              ? TextInputType.emailAddress
              : TextInputType.phone,
          validator: isEmail ? Validators.email : Validators.phoneNumber,
          onSubmitted: (_) => _submit(),
        ),
        SizedBox(height: 40.h),
        FilledFormButton(
          label: AppStrings.send,
          fields: [_recipient],
          isLoading: state.isLoading,
          onPressed: _submit,
        ),
      ],
    );
  }
}
