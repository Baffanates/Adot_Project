import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';

import 'reminder_repository_mock.mocks.dart';

void main() {
  group('AddAppointmentUsecase', () {
    late AddAppointmentUsecase addAppointmentUsecase;
    late MockReminderRepositoryImpl mockRepository;

    setUp(() {
      mockRepository = MockReminderRepositoryImpl();
      addAppointmentUsecase = AddAppointmentUsecase(mockRepository);
    });

    test('should add appointment successfully', () async {
      // Arrange
      final appointmentParams = AppointmentParams(
        title: 'Test Appointment',
        description: 'Test Description',
        date: DateTime.now(),
        time: DateTime.now(),
        frequency: 'daily',
        reminder: '5 minutes before',
        checklist: const [],
      );
      when(mockRepository.createAppointment(appointmentParams))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await addAppointmentUsecase(appointmentParams);

      // Assert
      expect(result, const Right(null));
      verify(mockRepository.createAppointment(appointmentParams)).called(1);
    });

    test('should return a failure when appointment creation fails', () async {
      // Arrange
      final appointmentParams = AppointmentParams(
        title: 'Test Appointment',
        description: 'Test Description',
        date: DateTime.now(),
        time: DateTime.now(),
        frequency: 'daily',
        reminder: '5 minutes before',
        checklist: const [],
      );
      final failure = ServerFailure();
      when(mockRepository.createAppointment(appointmentParams))
          .thenAnswer((_) async => Left(failure));

      // Act
      final result = await addAppointmentUsecase(appointmentParams);

      // Assert
      expect(result, Left(failure));
      verify(mockRepository.createAppointment(appointmentParams)).called(1);
    });
  });
}
