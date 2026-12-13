import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_doctor/features/authentication/data/models/login_model.dart';
import 'package:adot_doctor/features/authentication/data/repositories/authentication_repository.dart';
import 'package:adot_doctor/features/authentication/domain/entities/login_entity.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';

import 'authentication_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<NetworkInfoImpl>(),
  MockSpec<AuthenticationRemoteDataSourceImpl>()
])
void main() {
  late AuthenticationRepositoryImpl repository;
  late MockAuthenticationRemoteDataSourceImpl mockRemoteDataSource;
  late MockNetworkInfoImpl mockNetworkInfo;

  setUp(() {
    mockRemoteDataSource = MockAuthenticationRemoteDataSourceImpl();
    mockNetworkInfo = MockNetworkInfoImpl();
    repository = AuthenticationRepositoryImpl(
      authenticationRemoteDataSource: mockRemoteDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  const email = 'abc@gmail.com';
  const password = 'password';

  group('login', () {
    final LoginParams tLoginParams = LoginParams(
      password: password,
      email: email,
    );

    // Successful login
    test('should return a token when the call to remote data source is successful',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.login(loginParams: tLoginParams))
          .thenAnswer((_) async => LoginModel(isVerified: true, profileComplete: true, token: ''));
      // act
      final result = await repository.login(loginParams: tLoginParams);
      // assert
      expect(result, Right(null));
    });

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.login(loginParams: tLoginParams);
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.login(loginParams: tLoginParams))
          .thenThrow(ServerException());
      // act
      final result = await repository.login(loginParams: tLoginParams);
      // assert
      expect(result, Left(ServerFailure()));
    });
  });
}
