import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/coming_soon.dart';
import '../../../../core/widgets/app_icon.dart';

class MessageComposer extends StatefulWidget {
  const MessageComposer({required this.onSend, super.key});

  /// Returns why the message was not sent, or `null`.
  final Future<Failure?> Function(String text) onSend;

  @override
  State<MessageComposer> createState() => _MessageComposerState();
}

class _MessageComposerState extends State<MessageComposer> {
  final _text = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _text.text;
    if (_sending || text.trim().isEmpty) return;
    _sending = true;
    final failure = await widget.onSend(text);
    _sending = false;
    if (!mounted) return;

    if (failure == null) {
      _text.clear();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide.none,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
      child: TextField(
        controller: _text,
        textInputAction: TextInputAction.send,
        onSubmitted: (_) => _send(),
        decoration: InputDecoration(
          hintText: AppStrings.typeMessage,
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHighest,
          border: border,
          enabledBorder: border,
          focusedBorder: border,
          prefixIcon: IconButton(
            tooltip: AppStrings.emoji,
            onPressed: () => showComingSoon(context),
            icon: AppIcon(
              AppAssets.iconEmoji,
              color: theme.colorScheme.secondary,
            ),
          ),
          suffixIcon: ValueListenableBuilder(
            valueListenable: _text,
            builder: (context, value, _) => value.text.trim().isEmpty
                ? IconButton(
                    tooltip: AppStrings.attach,
                    onPressed: () => showComingSoon(context),
                    icon: AppIcon(
                      AppAssets.iconAddLink,
                      color: theme.colorScheme.secondary,
                    ),
                  )
                : IconButton(
                    tooltip: AppStrings.sendMessage,
                    onPressed: _send,
                    color: theme.colorScheme.secondary,
                    icon: const Icon(Icons.send),
                  ),
          ),
        ),
      ),
    );
  }
}
