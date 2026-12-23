import 'package:dio/dio.dart';
import 'package:flutter_tamplate/core/error/failure.dart';
import 'package:flutter_tamplate/core/storage/token_storage.dart';
import 'package:flutter_tamplate/core/utils/result.dart';
import 'package:flutter_tamplate/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_tamplate/features/auth/data/models/user_model.dart';
import 'package:flutter_tamplate/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_tamplate/features/auth/domain/entities/user.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

class _MockTokenStorage extends Mock implements TokenStorage {}

void main() {
  late _MockRemote remote;
  late _MockTokenStorage storage;
  late AuthRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    storage = _MockTokenStorage();
    repository = AuthRepositoryImpl(remote, storage);
    when(() => storage.save(any())).thenAnswer((_) async {});
  });

  Future<Result<User>> login() =>
      repository.login(email: 'a@b.com', password: 'secret');

  test('saves the token and returns the user', () async {
    when(() => remote.login(email: 'a@b.com', password: 'secret')).thenAnswer(
      (_) async =>
          (token: 'token', user: const UserModel(id: '1', email: 'a@b.com')),
    );

    expect(await login(), isA<Ok<User>>());
    verify(() => storage.save('token')).called(1);
  });

  test('maps a rejected login to UnauthorizedFailure', () async {
    final request = RequestOptions(path: 'auth/login');
    when(() => remote.login(email: 'a@b.com', password: 'secret')).thenThrow(
      DioException.badResponse(
        statusCode: 401,
        requestOptions: request,
        response: Response(
          requestOptions: request,
          statusCode: 401,
          data: {'message': 'Wrong password'},
        ),
      ),
    );

    final result = await login();

    expect(
      result,
      isA<Err<User>>().having(
        (err) => err.failure,
        'failure',
        isA<UnauthorizedFailure>().having(
          (failure) => failure.message,
          'message',
          'Wrong password',
        ),
      ),
    );
    verifyNever(() => storage.save(any()));
  });
}
