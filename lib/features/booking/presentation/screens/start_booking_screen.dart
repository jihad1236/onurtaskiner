import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../providers/booking_queries.dart';
import '../providers/create_booking_controller.dart';
import '../widgets/booking_form.dart';
import '../widgets/booking_venue_header.dart';

class StartBookingScreen extends ConsumerWidget {
  const StartBookingScreen({
    required this.venueId,
    required this.onBack,
    required this.onCreated,
    this.isFreePlan = false,
    this.onCompare,
    this.bottomNavigationBar,
    super.key,
  });

  final String venueId;
  final VoidCallback onBack;

  /// Receives the new booking's id.
  final ValueChanged<String> onCreated;

  /// Hides the venue details and calendar and locks decoration.
  final bool isFreePlan;
  final VoidCallback? onCompare;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(bookingFormOptionsProvider(venueId));
    final submission = ref.watch(createBookingControllerProvider);

    ref.listen(createBookingControllerProvider, (_, next) {
      if (next.isLoading) return;
      if (next.error case final Failure failure) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message)));
      } else if (next.value case final created?) {
        onCreated(created.booking.id);
      }
    });

    final showsHeader = !isFreePlan && options.hasValue;

    return Scaffold(
      appBar: showsHeader
          ? null
          : AppPageBar(title: AppStrings.startBooking, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: LoadableView(
        value: options,
        onRetry: () => ref.invalidate(bookingFormOptionsProvider(venueId)),
        builder: (value) => SingleChildScrollView(
          child: Column(
            children: [
              if (!isFreePlan)
                BookingVenueHeader(
                  venue: value.venue,
                  title: AppStrings.startBooking,
                  onBack: onBack,
                  onCompare: onCompare,
                ),
              Padding(
                padding: EdgeInsets.all(20.r),
                child: BookingForm(
                  options: value,
                  isFreePlan: isFreePlan,
                  isSubmitting: submission.isLoading,
                  onSubmit: ref
                      .read(createBookingControllerProvider.notifier)
                      .submit,
                  onCancel: onBack,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
