import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/failure_view.dart';
import '../providers/edit_profile_controller.dart';
import '../providers/profile_providers.dart';
import '../widgets/edit_profile_form.dart';

class EditProfileScreen extends ConsumerWidget {
  const EditProfileScreen({
    required this.onBack,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saving = ref.watch(editProfileProvider).isLoading;

    ref.listen(editProfileProvider, (_, next) {
      if (next.error case final Failure failure when !next.isLoading) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      }
    });

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.editProfile, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: ref
          .watch(userProfileProvider)
          .when(
            data: (profile) => EditProfileForm(
              profile: profile,
              isSaving: saving,
              onSave: (edited) async {
                final messenger = ScaffoldMessenger.of(context);
                final saved = await ref
                    .read(editProfileProvider.notifier)
                    .save(edited);
                if (!saved || !context.mounted) return;
                messenger.showSnackBar(
                  const SnackBar(content: Text(AppStrings.profileSaved)),
                );
                onBack();
              },
            ),
            error: (error, _) => FailureView(
              message: (error as Failure).message,
              onRetry: () => ref.invalidate(userProfileProvider),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
    );
  }
}
