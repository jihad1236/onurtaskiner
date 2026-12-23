import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../providers/venue_owner_controllers.dart';
import '../providers/venue_owner_providers.dart';

/// Collects a card until a payment provider's own form replaces it. What is
/// typed is checked here and then dropped: it is never stored or sent.
class AddCardScreen extends ConsumerStatefulWidget {
  const AddCardScreen({
    required this.onBack,
    required this.onAdded,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onAdded;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends ConsumerState<AddCardScreen> {
  static final _expiry = RegExp(r'^(0[1-9]|1[0-2])/\d{2}$');

  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  Future<void> _submit() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    final result = await ref.read(addPaymentDetailsProvider)();
    if (!mounted) return;
    setState(() => _isSaving = false);

    switch (result) {
      case Ok():
        ref.invalidate(ownerDashboardProvider);
        widget.onAdded();
      case Err(:final failure):
        showFailure(context, failure);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget field(
      String label,
      int maxLength,
      FormFieldValidator<String> validator, {
      bool digitsOnly = true,
      bool obscure = false,
    }) => TextFormField(
      keyboardType: digitsOnly ? TextInputType.number : TextInputType.datetime,
      obscureText: obscure,
      inputFormatters: [
        if (digitsOnly) FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(maxLength),
      ],
      decoration: InputDecoration(labelText: label),
      validator: validator,
    );

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.addCard, onBack: widget.onBack),
      bottomNavigationBar: widget.bottomNavigationBar,
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(20.r),
          children: [
            Text(
              AppStrings.addCardHint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 24.h),
            field(
              AppStrings.cardNumber,
              19,
              (value) => (value?.length ?? 0) >= 13
                  ? null
                  : AppStrings.cardNumberInvalid,
            ),
            SizedBox(height: 16.h),
            field(
              AppStrings.cardExpiry,
              5,
              (value) => _expiry.hasMatch(value ?? '')
                  ? null
                  : AppStrings.cardExpiryInvalid,
              digitsOnly: false,
            ),
            SizedBox(height: 16.h),
            field(
              AppStrings.cardCvc,
              4,
              (value) =>
                  (value?.length ?? 0) >= 3 ? null : AppStrings.cardCvcInvalid,
              obscure: true,
            ),
            SizedBox(height: 32.h),
            AppButton(
              label: AppStrings.continueLabel,
              isLoading: _isSaving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
