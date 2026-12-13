import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_saved_insights_usecase.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late GetSavedInsightsUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = GetSavedInsightsUseCase(insightRepository: mockRepository);
  });

  final insights = <InsightEntity>[]; // Mocked list of insights

  test('should get a list of insight entities from the repository', () async {
    // Arrange
    when(mockRepository.getSavedInsights())
        .thenAnswer((_) async => Right(insights));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, Right(insights));
    verify(mockRepository.getSavedInsights());
    verifyNoMoreInteractions(mockRepository);
  });
}
