import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../providers/venue_filter_provider.dart';
import '../widgets/venue_filter_form.dart';

class FilterScreen extends ConsumerStatefulWidget {
  const FilterScreen({
    required this.onBack,
    required this.onApplied,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onApplied;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends ConsumerState<FilterScreen> {
  // Edits stay local until Apply, so Cancel can drop them.
  late var _draft = ref.read(venueFilterProvider);

  @override
  Widget build(BuildContext context) {
    // Watched so the applied filter survives while this screen is open.
    ref.watch(venueFilterProvider);

    return Scaffold(
      appBar: AppPageBar(title: AppStrings.filter, onBack: widget.onBack),
      bottomNavigationBar: widget.bottomNavigationBar,
      body: ListView(
        padding: EdgeInsets.all(20.r),
        children: [
          VenueFilterForm(
            filter: _draft,
            onChanged: (filter) => setState(() => _draft = filter),
          ),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: AppStrings.cancel,
                  outlined: true,
                  onPressed: widget.onBack,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: AppButton(
                  label: AppStrings.apply,
                  onPressed: () {
                    ref.read(venueFilterProvider.notifier).apply(_draft);
                    widget.onApplied();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
