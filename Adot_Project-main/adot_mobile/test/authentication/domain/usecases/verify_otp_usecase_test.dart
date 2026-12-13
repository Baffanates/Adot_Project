import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/verify_otp.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'verify_otp_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late VerifyOtpUsecase verifyOtpUsecase;
  late MockAuthenticationRepository mockAuthenticationRepository;

  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    verifyOtpUsecase = VerifyOtpUsecase(mockAuthenticationRepository);
  });

  group('Verify OTP Use Case', () {
    final testPhoneNumber = '1234567890';
    final testOtp = '123456';
    final testPrevPage = 'login';
    const email = 'abc@gmail.com';
    const isByEmail = false;

    test('should verify OTP', () async {
      // Arrange
      when(mockAuthenticationRepository.verifyOtp(
        phoneNumber: testPhoneNumber,
        otp: testOtp,
        prevPage: testPrevPage,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Right(null));

      // Act
      final result = await verifyOtpUsecase(VerifyOtpUsecaseParam(
        phoneNumber: testPhoneNumber,
        otp: testOtp,
        prevPage: testPrevPage,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Right(null));
      verify(mockAuthenticationRepository.verifyOtp(
        phoneNumber: testPhoneNumber,
        otp: testOtp,
        prevPage: testPrevPage,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });

    test('should return failure when OTP verification fails', () async {
      // Arrange
      final failure = ServerFailure(); // You can define your own failure
      when(mockAuthenticationRepository.verifyOtp(
        phoneNumber: testPhoneNumber,
        otp: testOtp,
        prevPage: testPrevPage,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Left(failure));

      // Act
      final result = await verifyOtpUsecase(VerifyOtpUsecaseParam(
        phoneNumber: testPhoneNumber,
        otp: testOtp,
        prevPage: testPrevPage,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Left(failure));
      verify(mockAuthenticationRepository.verifyOtp(
        phoneNumber: testPhoneNumber,
        otp: testOtp,
        prevPage: testPrevPage,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });
  });
}
