import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_medication_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'reminder_repository_mock.mocks.dart';


void main() {
  late DeleteMedicationUsecase usecase;
  late MockReminderRepositoryImpl mockRepository;

  setUp(() {
    mockRepository = MockReminderRepositoryImpl();
    usecase = DeleteMedicationUsecase(mockRepository);
  });

  final tMedicationId = 'medication_id';

  test('should delete medication from the repository', () async {
    // Arrange
    when(mockRepository.deleteMedication(any))
        .thenAnswer((_) async => Right(null));

    // Act
    final result = await usecase(DeleteMedicationParam(id: tMedicationId));

    // Assert
    expect(result, Right(null));
    verify(mockRepository.deleteMedication(tMedicationId));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return a failure when deleting medication fails', () async {
    // Arrange
    final failure = ServerFailure(); // Define the failure type as needed
    when(mockRepository.deleteMedication(any))
        .thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(DeleteMedicationParam(id: tMedicationId));

    // Assert
    expect(result, Left(failure));
    verify(mockRepository.deleteMedication(tMedicationId));
    verifyNoMoreInteractions(mockRepository);
  });
}
