import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../repositories/services_repository.dart';

class SubmitProviderReview {
  const SubmitProviderReview(this._repository);

  final ServicesRepository _repository;

  Future<Result<void>> call(
    String providerId, {
    required int rating,
    required String comment,
  }) async {
    final text = comment.trim();
    if (text.isEmpty) {
      return const Err(UnexpectedFailure('Write a few words first.'));
    }
    return _repository.addReview(
      providerId,
      rating: rating.clamp(1, 5),
      comment: text,
    );
  }
}
