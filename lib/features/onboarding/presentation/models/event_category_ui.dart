import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/event_category.dart';

extension EventCategoryUi on EventCategory {
  String get label => switch (this) {
    EventCategory.corporate => AppStrings.categoryCorporate,
    EventCategory.wedding => AppStrings.categoryWedding,
    EventCategory.music => AppStrings.categoryMusic,
    EventCategory.exhibition => AppStrings.categoryExhibition,
    EventCategory.concert => AppStrings.categoryConcert,
    EventCategory.charity => AppStrings.categoryCharity,
    EventCategory.party => AppStrings.categoryParty,
    EventCategory.launch => AppStrings.categoryLaunch,
    EventCategory.tradeShow => AppStrings.categoryTradeShow,
  };

  String get image => switch (this) {
    EventCategory.corporate => AppAssets.categoryCorporate,
    EventCategory.wedding => AppAssets.categoryWedding,
    EventCategory.music => AppAssets.categoryMusic,
    EventCategory.exhibition => AppAssets.categoryExhibition,
    EventCategory.concert => AppAssets.categoryConcert,
    EventCategory.charity => AppAssets.categoryCharity,
    EventCategory.party => AppAssets.categoryParty,
    EventCategory.launch => AppAssets.categoryLaunch,
    EventCategory.tradeShow => AppAssets.categoryTradeShow,
  };
}
