import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/usecases/save_insight_usecase.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late SaveInsightUsecase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = SaveInsightUsecase(insightRepository: mockRepository);
  });

  final insightParams = SingleInsightParams(insightId: '123');

  test('should call the saveInsight method on the repository', () async {
    // Arrange
    when(mockRepository.saveInsight(insightParms: insightParams))
        .thenAnswer((_) async => const Right(null));

    // Act
    final result = await useCase(insightParams);

    // Assert
    expect(result, const Right(null));
    verify(mockRepository.saveInsight(insightParms: insightParams));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return a failure when the repository returns a failure',
      () async {
    // Arrange
    final failure = ServerFailure();
    when(mockRepository.saveInsight(insightParms: insightParams))
        .thenAnswer((_) async => Left(failure));

    // Act
    final result = await useCase(insightParams);

    // Assert
    expect(result, Left(failure));
    verify(mockRepository.saveInsight(insightParms: insightParams));
    verifyNoMoreInteractions(mockRepository);
  });
}
