import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/entities/additional_vitals_entity.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'resend_otp_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late AdditionalVitalsUseCase additionalVitalsUseCase;
  late MockAuthenticationRepository mockAuthenticationRepository;

  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    additionalVitalsUseCase = AdditionalVitalsUseCase(
      authenticationRepository: mockAuthenticationRepository,
    );
  });

  group('Additional Vitals Use Case', () {
    final testParams = AdditionalVitalsParams(
      lastMentrualCycle: DateTime.now(),
      bloodType: 'AB+',
      dueDate: DateTime.now(),
      selectedWeek: 20,
      isDiabetic: false,
      isHypotensive: false,
      isHypertensive: false,
      birthDate: DateTime.now(),
      numberOfChildren: 0,
      firstUltraSoundDate: DateTime.now(),
    );

    final testAdditionalVitalsEntity = AdditionalVitalsEntity();

    test('should return additional vitals entity from repository', () async {
      // Arrange
      when(mockAuthenticationRepository.sendAdditionalVitals(
              additionalVitalsParams: testParams))
          .thenAnswer((_) async => Right(testAdditionalVitalsEntity));

      // Act
      final result = await additionalVitalsUseCase(testParams);

      // Assert
      expect(result, Right(testAdditionalVitalsEntity));
      verify(mockAuthenticationRepository.sendAdditionalVitals(
          additionalVitalsParams: testParams));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });

    test('should return failure from repository', () async {
      // Arrange
      final failure = ServerFailure(); // You can define your own failure
      when(mockAuthenticationRepository.sendAdditionalVitals(
              additionalVitalsParams: testParams))
          .thenAnswer((_) async => Left(failure));

      // Act
      final result = await additionalVitalsUseCase(testParams);

      // Assert
      expect(result, Left(failure));
      verify(mockAuthenticationRepository.sendAdditionalVitals(
          additionalVitalsParams: testParams));
      verifyNoMoreInteractions(mockAuthenticationRepository);
    });
  });
}
