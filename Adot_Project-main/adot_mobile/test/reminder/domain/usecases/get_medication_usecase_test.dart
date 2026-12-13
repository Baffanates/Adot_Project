import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_medication_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'reminder_repository_mock.mocks.dart';

void main() {
  late GetMedicationsUseCase usecase;
  late MockReminderRepositoryImpl mockRepository;

  setUp(() {
    mockRepository = MockReminderRepositoryImpl();
    usecase = GetMedicationsUseCase(mockRepository);
  });

  final List<MedicationModel> tMedications = [];

  test('should get medications from the repository', () async {
    // Arrange
    when(mockRepository.getMedications())
        .thenAnswer((_) async => Right(tMedications));

    // Act
    final result = await usecase(null);

    // Assert
    expect(result, Right(tMedications));
    verify(mockRepository.getMedications());
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return a failure when getting medications fails', () async {
    // Arrange
    final failure = ServerFailure(); // Define the failure type as needed
    when(mockRepository.getMedications())
        .thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(null);

    // Assert
    expect(result, Left(failure));
    verify(mockRepository.getMedications());
    verifyNoMoreInteractions(mockRepository);
  });
}
