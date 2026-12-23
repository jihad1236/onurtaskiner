import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/invitation_providers.dart';
import '../providers/save_invitation_controller.dart';
import '../widgets/invitation_form.dart';

class EditInvitationScreen extends ConsumerWidget {
  const EditInvitationScreen({
    required this.eventId,
    required this.onBack,
    required this.onSaved,
    this.bottomNavigationBar,
    super.key,
  });

  final String eventId;
  final VoidCallback onBack;
  final VoidCallback onSaved;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saving = ref.watch(saveInvitationControllerProvider);

    ref.listen(saveInvitationControllerProvider, (_, next) {
      if (next.isLoading) return;
      if (next.error case final Failure failure) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      } else if (next.value ?? false) {
        onSaved();
      }
    });

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.editInvitation, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(invitationProvider(eventId)),
        onRetry: () => ref.invalidate(invitationProvider(eventId)),
        builder: (invitation) => InvitationForm(
          invitation: invitation,
          isSaving: saving.isLoading,
          onSave: ref.read(saveInvitationControllerProvider.notifier).save,
        ),
      ),
    );
  }
}
