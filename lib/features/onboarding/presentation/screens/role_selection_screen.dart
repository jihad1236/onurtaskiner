import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/onboarding_role.dart';
import '../models/role_ui.dart';
import '../providers/selected_role_provider.dart';
import '../widgets/role_card.dart';

class RoleSelectionScreen extends ConsumerWidget {
  const RoleSelectionScreen({required this.onContinue, super.key});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedRoleProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.r),
          children: [
            Text(AppStrings.selectRoleTitle, style: textTheme.headlineSmall),
            SizedBox(height: 8.h),
            Text(AppStrings.selectRoleSubtitle, style: textTheme.bodyLarge),
            SizedBox(height: 20.h),
            for (final role in OnboardingRole.values) ...[
              RoleCard(
                label: role.label,
                icon: role.icon,
                isSelected: role == selected,
                onTap: () =>
                    ref.read(selectedRoleProvider.notifier).select(role),
              ),
              SizedBox(height: 8.h),
            ],
            SizedBox(height: 40.h),
            AppButton(label: AppStrings.continueLabel, onPressed: onContinue),
          ],
        ),
      ),
    );
  }
}
