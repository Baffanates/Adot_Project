import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/resendOtp.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'resend_otp_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late ResendOtpUsecase resendOtpUsecase;
  late MockAuthenticationRepository mockAuthenticationRepository;

  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    resendOtpUsecase = ResendOtpUsecase(mockAuthenticationRepository);
  });

  const email = 'abc@gmail.com';
  const isByEmail = false;

  group('Resend OTP Use Case', () {
    final testPhoneNumber = '1234567890';

    test('should resend OTP', () async {
      // Arrange
      when(mockAuthenticationRepository.resendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Right(null));

      // Act
      final result = await resendOtpUsecase(ResendOtpParam(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Right(null));
      verify(mockAuthenticationRepository.resendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });

    test('should return failure when resending OTP fails', () async {
      // Arrange
      final failure = ServerFailure(); // You can define your own failure
      when(mockAuthenticationRepository.resendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Left(failure));

      // Act
      final result = await resendOtpUsecase(ResendOtpParam(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Left(failure));
      verify(mockAuthenticationRepository.resendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });
  });
}
