import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_todays_insights_usecase.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late GetTodaysInsightsUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = GetTodaysInsightsUseCase(insightRepository: mockRepository);
  });

  final insight = <InsightEntity>[];

  test('should get a list of todays insight entities from the repository', () async {
    // Arrange
    when(mockRepository.getTodaysInsights())
        .thenAnswer((_) async => Right(insight));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, Right(insight));
    verify(mockRepository.getTodaysInsights());
    verifyNoMoreInteractions(mockRepository);
  });
}
