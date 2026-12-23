import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/provider_profile.dart';
import 'work_card.dart';

class WorksTab extends StatelessWidget {
  const WorksTab({required this.profile, super.key});

  final ProviderProfile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final work in profile.works)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: WorkCard(work: work, author: profile.provider.name),
          ),
      ],
    );
  }
}
