import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/features/authentication/data/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_mobile/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';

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
  const isByEmail = false;

  group('signUp', () {
    final SignUpParams tSignUpParams = SignUpParams(
        firstName: '', lastName: '', email: '', password: '', phoneNumber: '');

    test('should check if the device is online', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      // act
      repository.signUp(signUpParams: tSignUpParams);
      // assert
      verify(mockNetworkInfo.isConnected);
    });

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.signUp(signUpParams: tSignUpParams);
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.signUp(signUpParams: tSignUpParams))
          .thenThrow(ServerException());
      // act
      final result = await repository.signUp(signUpParams: tSignUpParams);
      // assert
      expect(result, Left(ServerFailure()));
    });

    test(
        'should return UserAlreadyRegisteredFailure when UserAlreadyRegisteredException is raised',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.signUp(signUpParams: tSignUpParams))
          .thenThrow(UserAlreadyRegisteredException());
      // act
      final result = await repository.signUp(signUpParams: tSignUpParams);
      // assert
      expect(result, left(UserAlreadyRegisteredFailure()));
    });
  });

  group('verifyOtp', () {
    final String tPhoneNumber = '1234567890';
    final String tOtp = '123456';
    final String tPrevPage = 'signup';

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.verifyOtp(
        phoneNumber: tPhoneNumber,
        otp: tOtp,
        prevPage: tPrevPage,
        email: email,
        isByEmail: isByEmail,
      );
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.verifyOtp(
        phoneNumber: tPhoneNumber,
        otp: tOtp,
        prevPage: tPrevPage,
        email: email,
        isByEmail: isByEmail,
      )).thenThrow(ServerException());
      // act
      final result = await repository.verifyOtp(
          phoneNumber: tPhoneNumber,
          otp: tOtp,
          prevPage: tPrevPage,
          email: email,
          isByEmail: isByEmail);
      // assert
      expect(result, Left(ServerFailure()));
    });

    // Add more tests for successful verification, etc.
  });

  group('login', () {
    final LoginParams tLoginParams = LoginParams(
      phoneNumber: '1234567890',
      password: 'password',
      isByEmail: false,
      email: '',
    );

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

    // Add more tests for successful login, etc.
  });
  group('resendOtp', () {
    final String tPhoneNumber = '1234567890';

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.resendOtp(
        phoneNumber: tPhoneNumber,
        isByEmail: isByEmail,
        email: email,
      );
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.resendOtp(
        phoneNumber: tPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenThrow(ServerException());
      // act
      final result = await repository.resendOtp(
        phoneNumber: tPhoneNumber,
        isByEmail: isByEmail,
        email: email,
      );
      // assert
      expect(result, Left(ServerFailure()));
    });

    // Add more tests for successful OTP resend, etc.
  });
  group('sendAdditionalVitals', () {
    final AdditionalVitalsParams tAdditionalVitalsParams =
        AdditionalVitalsParams(
      lastMentrualCycle: DateTime(2024, 1, 1),
      bloodType: 'AB+',
      dueDate: DateTime(2024, 12, 31),
      isDiabetic: false,
      isHypotensive: true,
      isHypertensive: false,
      birthDate: DateTime(1990, 1, 1),
      numberOfChildren: 2,
      firstUltraSoundDate: DateTime(2024, 2, 1),
      selectedWeek: 20,
    );

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.sendAdditionalVitals(
          additionalVitalsParams: tAdditionalVitalsParams);
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.sendAdditionalVitals(
              additionalVitalsParams: tAdditionalVitalsParams))
          .thenThrow(ServerException());
      // act
      final result = await repository.sendAdditionalVitals(
          additionalVitalsParams: tAdditionalVitalsParams);
      // assert
      expect(result, Left(ServerFailure()));
    });
  });
  group('resetPassword', () {
    final String tPhoneNumber = '1234567890';
    final String tPassword = 'newPassword123';

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.resetPassword(
        phoneNumber: tPhoneNumber,
        password: tPassword,
        email: email,
        isByEmail: isByEmail,
      );
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.resetPassword(
        phoneNumber: tPhoneNumber,
        password: tPassword,
        email: email,
        isByEmail: isByEmail,
      )).thenThrow(ServerException());
      // act
      final result = await repository.resetPassword(
        phoneNumber: tPhoneNumber,
        password: tPassword,
        email: email,
        isByEmail: isByEmail,
      );
      // assert
      expect(result, Left(ServerFailure()));
    });

    // Add more tests for successful password reset, etc.
  });
  group('sendOtp', () {
    final String tPhoneNumber = '1234567890';

    test(
        'should return NetworkFailure when device is not connected to the internet',
        () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      // act
      final result = await repository.sendOtp(
        phoneNumber: tPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      );
      // assert
      expect(result, Left(NetworkFailure()));
    });

    test('should return ServerFailure when a ServerException occurs', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.sendOtp(
        phoneNumber: tPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenThrow(ServerException());
      // act
      final result = await repository.sendOtp(
        phoneNumber: tPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      );
      // assert
      expect(result, Left(ServerFailure()));
    });

    // Add more tests for successful OTP sending, etc.
  });
}
