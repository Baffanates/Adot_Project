import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_appointment_usecase.dart';
import 'package:dartz/dartz.dart';

import 'reminder_repository_mock.mocks.dart';


void main() {
  group('DeleteAppointmentUsecase', () {
    late DeleteAppointmentUsecase deleteAppointmentUsecase;
    late MockReminderRepositoryImpl mockRepository;

    setUp(() {
      mockRepository = MockReminderRepositoryImpl();
      deleteAppointmentUsecase = DeleteAppointmentUsecase(mockRepository);
    });

    test('should delete appointment successfully', () async {
      // Arrange
      const String appointmentId = '1';
      when(mockRepository.deleteAppointment(appointmentId))
          .thenAnswer((_) async => Right(null));

      // Act
      final result = await deleteAppointmentUsecase(DeleteAppointmentParam(id: appointmentId));

      // Assert
      expect(result, Right(null));
      verify(mockRepository.deleteAppointment(appointmentId)).called(1);
    });

    test('should return a failure when appointment deletion fails', () async {
      // Arrange
      const String appointmentId = '1';
      final failure = ServerFailure(); // assuming this failure is returned by the repository
      when(mockRepository.deleteAppointment(appointmentId))
          .thenAnswer((_) async => Left(failure));

      // Act
      final result = await deleteAppointmentUsecase(DeleteAppointmentParam(id: appointmentId));

      // Assert
      expect(result, Left(failure));
      verify(mockRepository.deleteAppointment(appointmentId)).called(1);
    });
  });
}
