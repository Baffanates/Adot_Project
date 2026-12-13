import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_appointment_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:dartz/dartz.dart';

import 'reminder_repository_mock.mocks.dart';

void main() {
  group('GetAppointmentUseCase', () {
    late GetAppointmentUseCase getAppointmentUseCase;
    late MockReminderRepositoryImpl mockRepository;

    setUp(() {
      mockRepository = MockReminderRepositoryImpl();
      getAppointmentUseCase = GetAppointmentUseCase(mockRepository);
    });

    test('should get appointments successfully', () async {
      // Arrange
      final List<AppointmentModel> appointments =
          []; // Add sample appointment data
      when(mockRepository.getAppointments()).thenAnswer((_) async => Right(appointments));

      // Act
      final result = await getAppointmentUseCase(null);

      // Assert
      expect(result, Right(appointments));
      verify(mockRepository.getAppointments()).called(1);
    });

    test('should return a failure when getting appointments fails', () async {
      // Arrange
      final failure =
          ServerFailure(); // assuming this failure is returned by the repository
      when(mockRepository.getAppointments())
          .thenAnswer((_) async => Left(failure));

      // Act
      final result = await getAppointmentUseCase(null);

      // Assert
      expect(result, Left(failure));
      verify(mockRepository.getAppointments()).called(1);
    });
  });
}
