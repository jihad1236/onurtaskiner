import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/media_picker_sheet.dart';
import '../../domain/entities/verification_request.dart';
import '../providers/verification_providers.dart';
import '../widgets/upload_box.dart';

class VerificationFormScreen extends ConsumerStatefulWidget {
  const VerificationFormScreen({
    required this.initialName,
    required this.onBack,
    required this.onSubmitted,
    super.key,
  });

  final String initialName;
  final VoidCallback onBack;
  final VoidCallback onSubmitted;

  @override
  ConsumerState<VerificationFormScreen> createState() =>
      _VerificationFormScreenState();
}

class _VerificationFormScreenState
    extends ConsumerState<VerificationFormScreen> {
  static const _maxBytes = 1024 * 1024;

  late final _name = TextEditingController(text: widget.initialName);
  final _bio = TextEditingController();
  String? _nationalId;
  String? _certificate;
  bool _isSending = false;

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _pick(ValueChanged<String> use) async {
    final file = await pickMedia(context, mode: MediaPickerMode.photo);
    if (file == null) return;
    final size = await file.length();
    if (!mounted) return;
    if (size > _maxBytes) {
      showFailure(context, const UnexpectedFailure(AppStrings.fileTooLarge));
      return;
    }
    setState(() => use(file.path));
  }

  Future<void> _submit() async {
    if (_isSending) return;
    setState(() => _isSending = true);
    final result = await ref.read(submitVerificationProvider)(
      VerificationRequest(
        fullName: _name.text,
        nationalId: _nationalId ?? '',
        businessCertificate: _certificate ?? '',
        bio: _bio.text.trim(),
      ),
    );
    if (!mounted) return;
    setState(() => _isSending = false);

    switch (result) {
      case Ok():
        widget.onSubmitted();
      case Err(:final failure):
        showFailure(context, failure);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppPageBar(
        title: AppStrings.verificationSubmission,
        onBack: widget.onBack,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.r),
          children: [
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: AppStrings.fullName),
            ),
            SizedBox(height: 20.h),
            UploadBox(
              title: AppStrings.nationalId,
              path: _nationalId,
              onTap: () => _pick((path) => _nationalId = path),
            ),
            SizedBox(height: 20.h),
            UploadBox(
              title: AppStrings.businessCertificate,
              path: _certificate,
              onTap: () => _pick((path) => _certificate = path),
            ),
            SizedBox(height: 20.h),
            TextField(
              controller: _bio,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: AppStrings.shortBio,
                alignLabelWithHint: true,
              ),
            ),
            SizedBox(height: 32.h),
            AppButton(
              label: AppStrings.submit,
              height: 48,
              isLoading: _isSending,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
