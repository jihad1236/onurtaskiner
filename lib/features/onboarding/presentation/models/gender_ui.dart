import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/gender.dart';

extension GenderUi on Gender {
  String get label => switch (this) {
    Gender.male => AppStrings.genderMale,
    Gender.female => AppStrings.genderFemale,
    Gender.other => AppStrings.genderOther,
  };
}
