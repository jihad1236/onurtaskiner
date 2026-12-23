import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/booking_timeline.dart';
import '../providers/booking_request_controller.dart';
import '../providers/catalogue_providers.dart';
import '../widgets/async_body.dart';
import '../widgets/booking_request_form.dart';
import '../widgets/provider_identity.dart';

class BookingRequestScreen extends ConsumerWidget {
  const BookingRequestScreen({
    required this.providerId,
    required this.onBack,
    required this.onMessage,
    required this.onRequestSent,
    this.bottomNavigationBar,
    super.key,
  });

  final String providerId;
  final VoidCallback onBack;
  final ValueChanged<String> onMessage;

  /// Receives the new booking's id.
  final ValueChanged<String> onRequestSent;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sending = ref.watch(bookingRequestControllerProvider);
    final gold = Theme.of(context).colorScheme.secondary;

    ref.listen(bookingRequestControllerProvider, (_, next) {
      if (next.isLoading) return;

      if (next.error case final Failure failure) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      } else if (next.value case final booking?) {
        onRequestSent(booking.id);
      }
    });

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.hireTitle, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: AsyncBody(
        value: ref.watch(providerProfileProvider(providerId)),
        onRetry: () => ref.invalidate(providerProfileProvider(providerId)),
        // Not a lazy list: a field scrolled away must still be validated.
        builder: (profile) => SingleChildScrollView(
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProviderIdentity(provider: profile.provider),
              Center(
                child: TextButton.icon(
                  onPressed: () => onMessage(providerId),
                  style: TextButton.styleFrom(foregroundColor: gold),
                  icon: const AppIcon(AppAssets.iconChat, size: 18),
                  label: const Text(AppStrings.providerMessage),
                ),
              ),
              const BookingTimeline(reached: 1),
              SizedBox(height: 16.h),
              BookingRequestForm(
                profile: profile,
                isSending: sending.isLoading,
                onSend: ref
                    .read(bookingRequestControllerProvider.notifier)
                    .send,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
