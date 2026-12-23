import '../../../../core/utils/result.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class SaveProfile {
  const SaveProfile(this._repository);

  final ProfileRepository _repository;

  Future<Result<void>> call(UserProfile profile) => _repository.saveProfile(
    UserProfile(
      firstName: profile.firstName.trim(),
      lastName: profile.lastName.trim(),
      email: profile.email.trim(),
      country: profile.country.trim(),
      city: profile.city.trim(),
      image: profile.image,
    ),
  );
}
