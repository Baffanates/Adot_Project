import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_appointment_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:dartz/dartz.dart';

import 'reminder_repository_mock.mocks.dart';

void main() {
  group('EditAppointmentUsecase', () {
    late EditAppointmentUsecase editAppointmentUsecase;
    late MockReminderRepositoryImpl mockRepository;

    setUp(() {
      mockRepository = MockReminderRepositoryImpl();
      editAppointmentUsecase = EditAppointmentUsecase(mockRepository);
    });

    test('should edit appointment successfully', () async {
      // Arrange
      final appointmentParams = AppointmentParams(
        id: '1',
        title: 'Test Appointment',
        description: 'Test Description',
        date: DateTime.now(),
        time: DateTime.now(),
        frequency: 'daily',
        reminder: '5 minutes before',
        checklist: [],
      );
      when(mockRepository.editAppointment(appointmentParams))
          .thenAnswer((_) async => Right(null));

      // Act
      final result = await editAppointmentUsecase(appointmentParams);

      // Assert
      expect(result, Right(null));
      verify(mockRepository.editAppointment(appointmentParams)).called(1);
    });

    test('should return a failure when appointment editing fails', () async {
      // Arrange
      final appointmentParams = AppointmentParams(
        id: '1',
        title: 'Test Appointment',
        description: 'Test Description',
        date: DateTime.now(),
        time: DateTime.now(),
        frequency: 'daily',
        reminder: '5 minutes before',
        checklist: [],
      );
      final failure =
          ServerFailure(); // assuming this failure is returned by the repository
      when(mockRepository.editAppointment(appointmentParams))
          .thenAnswer((_) async => Left(failure));

      // Act
      final result = await editAppointmentUsecase(appointmentParams);

      // Assert
      expect(result, Left(failure));
      verify(mockRepository.editAppointment(appointmentParams)).called(1);
    });
  });
}
