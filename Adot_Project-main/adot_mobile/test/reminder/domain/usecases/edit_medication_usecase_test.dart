import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_medication_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'reminder_repository_mock.mocks.dart';


void main() {
  late EditMedicationUsecase usecase;
  late MockReminderRepositoryImpl mockRepository;

  setUp(() {
    mockRepository = MockReminderRepositoryImpl();
    usecase = EditMedicationUsecase(mockRepository);
  });

  final tMedicationParams = MedicationParams(
    id: 'medication_id',
    name: 'Medicine A',
    type: 'Tablet',
    dosage: '500mg',
    time: DateTime.now(),
    mealTime: 'After meal',
    frequency: 'Daily',
    reminder: 'Reminder A',
    startDate: DateTime.now(),
  );

  test('should edit medication in the repository', () async {
    // Arrange
    when(mockRepository.editMedication(any))
        .thenAnswer((_) async => Right(null));

    // Act
    final result = await usecase(tMedicationParams);

    // Assert
    expect(result, Right(null));
    verify(mockRepository.editMedication(tMedicationParams));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return a failure when editing medication fails', () async {
    // Arrange
    final failure = ServerFailure(); // Define the failure type as needed
    when(mockRepository.editMedication(any))
        .thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(tMedicationParams);

    // Assert
    expect(result, Left(failure));
    verify(mockRepository.editMedication(tMedicationParams));
    verifyNoMoreInteractions(mockRepository);
  });
}
