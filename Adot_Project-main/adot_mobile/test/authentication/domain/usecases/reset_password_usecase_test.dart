import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/reset_password.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'reset_password_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late ResetPasswordUsecase resetPasswordUsecase;
  late MockAuthenticationRepository mockAuthenticationRepository;

  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    resetPasswordUsecase = ResetPasswordUsecase(mockAuthenticationRepository);
  });
  const email = 'abc@gmail.com';
  const isByEmail = false;

  group('Reset Password Use Case', () {
    final testPhoneNumber = '1234567890';
    final testPassword = 'testPassword';

    test('should reset password', () async {
      // Arrange
      when(mockAuthenticationRepository.resetPassword(
        password: testPassword,
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Right(null));

      // Act
      final result = await resetPasswordUsecase(ResetPasswordUsecaseParam(
        password: testPassword,
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Right(null));
      verify(mockAuthenticationRepository.resetPassword(
        password: testPassword,
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });

    test('should return failure when resetting password fails', () async {
      // Arrange
      final failure = ServerFailure(); // You can define your own failure
      when(mockAuthenticationRepository.resetPassword(
        password: testPassword,
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      )).thenAnswer((_) async => Left(failure));

      // Act
      final result = await resetPasswordUsecase(ResetPasswordUsecaseParam(
        password: testPassword,
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));

      // Assert
      expect(result, Left(failure));
      verify(mockAuthenticationRepository.resetPassword(
        password: testPassword,
        phoneNumber: testPhoneNumber,
        email: email,
        isByEmail: isByEmail,
      ));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });
  });
}
