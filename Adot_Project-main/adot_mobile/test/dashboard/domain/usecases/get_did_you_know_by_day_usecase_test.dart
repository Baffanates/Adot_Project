import 'package:flutter_test/flutter_test.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_by_day_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:mockito/mockito.dart';

import 'dashboard_repository_mock.mocks.dart';

void main() {
  late GetDidYouKnowByDayUsecase usecase;
  late MockDashboardRepositoryImpl mockRepository;

  setUp(() {
    mockRepository = MockDashboardRepositoryImpl();
    usecase = GetDidYouKnowByDayUsecase(mockRepository);
  });

  // Test cases
  group('GetDidYouKnowByDayUsecase', () {
    const testDay = 1; // Example day for testing

    test('should get DidYouKnowEntity from the repository', () async {
      // Arrange
      final testEntity = DidYouKnowEntity(
        category: 'category',
        trimester: 1,
        day: 1,
        text: 'text',
      );
      when(mockRepository.getDidYouKnowInfoByDay(day: testDay))
          .thenAnswer((_) async => Right(testEntity));

      // Act
      final result = await usecase(DidYouKnowByDayParam(testDay));

      // Assert
      expect(result, Right(testEntity));
      verify(mockRepository.getDidYouKnowInfoByDay(day: testDay));
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return Failure from the repository', () async {
      // Arrange
      final testFailure = ServerFailure(); // Example failure for testing
      when(mockRepository.getDidYouKnowInfoByDay(day: testDay))
          .thenAnswer((_) async => Left(testFailure));

      // Act
      final result = await usecase(DidYouKnowByDayParam(testDay));

      // Assert
      expect(result, Left(testFailure));
      verify(mockRepository.getDidYouKnowInfoByDay(day: testDay));
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
