import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';

/// Six boxes drawn over one invisible field, so paste and autofill work.
class OtpInput extends StatelessWidget {
  const OtpInput({required this.controller, super.key});

  static const length = 6;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        ListenableBuilder(
          listenable: controller,
          builder: (context, _) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (var i = 0; i < length; i++)
                Container(
                  width: 44.w,
                  height: 48.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: i == controller.text.length
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    i < controller.text.length ? controller.text[i] : '',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
            ],
          ),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            alwaysIncludeSemantics: true,
            child: TextField(
              controller: controller,
              autofocus: true,
              showCursor: false,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(length),
              ],
              decoration: const InputDecoration(labelText: AppStrings.otpCode),
            ),
          ),
        ),
      ],
    );
  }
}
