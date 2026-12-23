import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../providers/catalogue_providers.dart';
import '../widgets/async_body.dart';
import '../widgets/category_card.dart';

class AdditionalServicesScreen extends ConsumerWidget {
  const AdditionalServicesScreen({
    required this.onBack,
    required this.onOpenCategory,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final ValueChanged<String> onOpenCategory;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.additionalServices, onBack: onBack),
      bottomNavigationBar: bottomNavigationBar,
      body: AsyncBody(
        value: ref.watch(serviceCategoriesProvider),
        onRetry: () => ref.invalidate(serviceCategoriesProvider),
        builder: (categories) => GridView.builder(
          padding: EdgeInsets.all(20.r),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16.h,
            crossAxisSpacing: 16.w,
            childAspectRatio: 0.92,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) => CategoryCard(
            category: categories[index],
            onTap: () => onOpenCategory(categories[index].id),
          ),
        ),
      ),
    );
  }
}
