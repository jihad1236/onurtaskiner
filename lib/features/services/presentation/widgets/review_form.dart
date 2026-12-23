import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/app_icon.dart';
import '../providers/catalogue_providers.dart';
import '../providers/services_providers.dart';

class ReviewForm extends ConsumerStatefulWidget {
  const ReviewForm({required this.providerId, super.key});

  final String providerId;

  @override
  ConsumerState<ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends ConsumerState<ReviewForm> {
  final _comment = TextEditingController();
  int _stars = 5;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final result = await ref.read(submitProviderReviewProvider)(
      widget.providerId,
      rating: _stars,
      comment: _comment.text,
    );
    if (!mounted) return;

    switch (result) {
      case Ok():
        _comment.clear();
        ref.invalidate(providerProfileProvider(widget.providerId));
      case Err(:final failure):
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).colorScheme.secondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _comment,
          maxLines: 2,
          minLines: 1,
          decoration: const InputDecoration(
            labelText: AppStrings.providerReviewLabel,
            hintText: AppStrings.providerReviewHint,
          ),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 8.w,
          children: [
            for (var stars = 5; stars >= 1; stars--)
              ChoiceChip(
                selected: _stars == stars,
                showCheckmark: false,
                onSelected: (_) => setState(() => _stars = stars),
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('$stars'),
                    SizedBox(width: 4.w),
                    AppIcon(
                      AppAssets.iconStar,
                      size: 12.r,
                      color: AppColors.secondary,
                    ),
                  ],
                ),
              ),
          ],
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: _submit,
            style: TextButton.styleFrom(foregroundColor: gold),
            child: const Text(AppStrings.providerSubmitReview),
          ),
        ),
      ],
    );
  }
}
