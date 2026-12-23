import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../domain/entities/guest.dart';
import '../../domain/entities/guest_status.dart';
import 'guest_filter_bar.dart';
import 'guest_tile.dart';

class GuestListContent extends StatefulWidget {
  const GuestListContent({required this.guests, super.key});

  final List<Guest> guests;

  @override
  State<GuestListContent> createState() => _GuestListContentState();
}

class _GuestListContentState extends State<GuestListContent> {
  GuestStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final shown = [
      for (final guest in widget.guests)
        if (_filter == null || guest.status == _filter) guest,
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          GuestFilterBar(
            guests: widget.guests,
            selected: _filter,
            onSelected: (status) => setState(() => _filter = status),
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: shown.isEmpty
                ? const EmptyState(title: AppStrings.noGuests)
                : ListView.builder(
                    itemCount: shown.length,
                    itemBuilder: (_, index) => GuestTile(guest: shown[index]),
                  ),
          ),
        ],
      ),
    );
  }
}
