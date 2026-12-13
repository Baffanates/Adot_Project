import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sendOtpUsecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'send_otp_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late SendOtpUsecase sendOtpUsecase;
  late MockAuthenticationRepository mockAuthenticationRepository;
  const email = 'abc@gmail.com';
  const isByEmail = false;
  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    sendOtpUsecase = SendOtpUsecase(mockAuthenticationRepository);
  });

  group('Send OTP Use Case', () {
    final testPhoneNumber = '1234567890';

    test('should send OTP', () async {
      // Arrange
      when(mockAuthenticationRepository.sendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Right(null));

      // Act
      final result = await sendOtpUsecase(SendOtpUsecaseParam(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Right(null));
      verify(mockAuthenticationRepository.sendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });

    test('should return failure when sending OTP fails', () async {
      // Arrange
      final failure = ServerFailure(); // You can define your own failure
      when(mockAuthenticationRepository.sendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Left(failure));

      // Act
      final result = await sendOtpUsecase(SendOtpUsecaseParam(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Left(failure));
      verify(mockAuthenticationRepository.sendOtp(
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });
  });
}
