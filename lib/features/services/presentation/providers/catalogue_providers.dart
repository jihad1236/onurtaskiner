import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/guard.dart';
import '../../domain/entities/provider_profile.dart';
import '../../domain/entities/service_category.dart';
import '../../domain/entities/service_provider.dart';
import 'services_providers.dart';

final serviceCategoriesProvider =
    FutureProvider.autoDispose<List<ServiceCategory>>(
      (ref) async => (await ref.watch(getServiceCategoriesProvider)()).orThrow,
    );

final categoryProvidersProvider = FutureProvider.autoDispose
    .family<List<ServiceProvider>, String>(
      (ref, categoryId) async =>
          (await ref.watch(getServiceProvidersProvider)(categoryId)).orThrow,
    );

final providerProfileProvider = FutureProvider.autoDispose
    .family<ProviderProfile, String>(
      (ref, providerId) async =>
          (await ref.watch(getProviderProfileProvider)(providerId)).orThrow,
    );
