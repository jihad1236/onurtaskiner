import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../providers/catalogue_providers.dart';
import '../widgets/async_body.dart';
import '../widgets/provider_search_field.dart';
import '../widgets/provider_tile.dart';
import '../widgets/providers_cover.dart';

class ServiceProvidersScreen extends ConsumerStatefulWidget {
  const ServiceProvidersScreen({
    required this.categoryId,
    required this.onBack,
    required this.onOpenProvider,
    this.bottomNavigationBar,
    super.key,
  });

  final String categoryId;
  final VoidCallback onBack;
  final ValueChanged<String> onOpenProvider;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<ServiceProvidersScreen> createState() =>
      _ServiceProvidersScreenState();
}

class _ServiceProvidersScreenState
    extends ConsumerState<ServiceProvidersScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(serviceCategoriesProvider).value ?? const [];
    final title = categories
        .where((category) => category.id == widget.categoryId)
        .map((category) => category.providersTitle)
        .join();

    return Scaffold(
      bottomNavigationBar: widget.bottomNavigationBar,
      body: Column(
        children: [
          ProvidersCover(title: title, onBack: widget.onBack),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 12.h),
            child: ProviderSearchField(
              hint: '${AppStrings.providerSearchPrefix} $title...',
              onChanged: (query) => setState(() => _query = query),
            ),
          ),
          Expanded(
            child: AsyncBody(
              value: ref.watch(categoryProvidersProvider(widget.categoryId)),
              onRetry: () =>
                  ref.invalidate(categoryProvidersProvider(widget.categoryId)),
              builder: (all) {
                final needle = _query.trim().toLowerCase();
                final shown = [
                  for (final provider in all)
                    if (provider.name.toLowerCase().contains(needle)) provider,
                ];
                if (shown.isEmpty) {
                  return const Center(child: Text(AppStrings.nothingFound));
                }
                return ListView.separated(
                  padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
                  itemCount: shown.length,
                  separatorBuilder: (_, _) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) => ProviderTile(
                    provider: shown[index],
                    onTap: () => widget.onOpenProvider(shown[index].id),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
