import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/invitation_providers.dart';
import '../widgets/guest_list_content.dart';

class GuestListScreen extends ConsumerWidget {
  const GuestListScreen({
    required this.eventId,
    required this.onBack,
    this.bottomNavigationBar,
    super.key,
  });

  final String eventId;
  final VoidCallback onBack;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.guestList, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: ref.watch(guestsProvider(eventId)),
        onRetry: () => ref.invalidate(guestsProvider(eventId)),
        builder: (guests) => GuestListContent(guests: guests),
      ),
    );
  }
}
