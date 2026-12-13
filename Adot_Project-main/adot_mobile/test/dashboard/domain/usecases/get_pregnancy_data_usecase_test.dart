import 'package:adot_mobile/features/dashboard/data/models/pregnancy_data_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_pregnancy_data_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:mockito/mockito.dart';

import 'dashboard_repository_mock.mocks.dart';

void main() {
  late GetPregnancyDataUseCase usecase;
  late MockDashboardRepositoryImpl mockRepository;

  setUp(() {
    mockRepository = MockDashboardRepositoryImpl();
    usecase = GetPregnancyDataUseCase(dashboardRepository: mockRepository);
  });

  // Test cases
  group('GetPregnancyDataUseCase', () {
    test('should get PregnancyDataEntity from the repository', () async {
      // Arrange
      final testEntity = PregnancyDataModel(
        weekOfPregnancy: 1,
        trimester: 1,
        months: 1,
        remainingDays: 1,
        progressPercent: 1,
        smallImageUrl: 'smallImageUrl',
        largeImageUrl: 'largeImageUrl',
      );
      when(mockRepository.getPregnancyData())
          .thenAnswer((_) async => Right(testEntity));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, Right(testEntity));
      verify(mockRepository.getPregnancyData());
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return Failure from the repository', () async {
      // Arrange
      final testFailure = ServerFailure(); // Example failure for testing
      when(mockRepository.getPregnancyData())
          .thenAnswer((_) async => Left(testFailure));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, Left(testFailure));
      verify(mockRepository.getPregnancyData());
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
