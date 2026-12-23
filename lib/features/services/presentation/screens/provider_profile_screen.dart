import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../providers/catalogue_providers.dart';
import '../providers/favourite_providers_provider.dart';
import '../widgets/async_body.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_summary.dart';
import '../widgets/reviews_tab.dart';
import '../widgets/works_tab.dart';

class ProviderProfileScreen extends ConsumerStatefulWidget {
  const ProviderProfileScreen({
    required this.providerId,
    required this.onBack,
    required this.onMessage,
    required this.onHire,
    this.bottomNavigationBar,
    super.key,
  });

  final String providerId;
  final VoidCallback onBack;
  final ValueChanged<String> onMessage;
  final ValueChanged<String> onHire;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<ProviderProfileScreen> createState() =>
      _ProviderProfileScreenState();
}

class _ProviderProfileScreenState extends ConsumerState<ProviderProfileScreen> {
  bool _showsReviews = false;

  @override
  Widget build(BuildContext context) {
    final id = widget.providerId;
    final profile = ref.watch(providerProfileProvider(id));
    final isFavourite = ref.watch(favouriteProvidersProvider).contains(id);
    final gold = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      // The cover photo carries the back button once it has loaded.
      appBar: profile.hasValue
          ? null
          : AppPageBar(title: '', onBack: widget.onBack),
      bottomNavigationBar: widget.bottomNavigationBar,
      body: AsyncBody(
        value: profile,
        onRetry: () => ref.invalidate(providerProfileProvider(id)),
        builder: (value) => ListView(
          padding: EdgeInsets.zero,
          children: [
            ProfileHeader(
              coverImage: value.coverImage,
              avatar: value.provider.avatar,
              onBack: widget.onBack,
              isFavourite: isFavourite,
              onFavourite: () =>
                  ref.read(favouriteProvidersProvider.notifier).toggle(id),
            ),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileSummary(
                    provider: value.provider,
                    onMessage: () => widget.onMessage(id),
                    onHire: () => widget.onHire(id),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      for (final (label, isReviews) in const [
                        (AppStrings.providerWorks, false),
                        (AppStrings.reviewsTitle, true),
                      ])
                        TextButton(
                          onPressed: () =>
                              setState(() => _showsReviews = isReviews),
                          style: TextButton.styleFrom(
                            foregroundColor: _showsReviews == isReviews
                                ? gold
                                : Theme.of(context).colorScheme.onSurface,
                          ),
                          child: Text(label),
                        ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  _showsReviews
                      ? ReviewsTab(profile: value)
                      : WorksTab(profile: value),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
