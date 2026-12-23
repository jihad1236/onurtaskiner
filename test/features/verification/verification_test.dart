import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/verification/domain/entities/verification_request.dart';
import 'package:flutter_tamplate/features/verification/presentation/providers/verification_providers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the badge needs a complete submission and a payment', () async {
    final scope = ProviderContainer.test();
    final submit = scope.read(submitVerificationProvider);
    final activate = scope.read(activateVerificationProvider);

    final incomplete = await submit(
      const VerificationRequest(
        fullName: 'Guy Hawkins',
        nationalId: '',
        businessCertificate: '',
      ),
    );
    expect(incomplete, isA<Err<void>>());
    expect(await activate(), isA<Err<void>>());

    final complete = await submit(
      const VerificationRequest(
        fullName: 'Guy Hawkins',
        nationalId: 'id.png',
        businessCertificate: 'certificate.png',
      ),
    );
    expect(complete, isA<Ok<void>>());
    expect(await activate(), isA<Ok<void>>());
    expect(await scope.read(isVerifiedProvider.future), isTrue);
  });
}
