import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late GetSingleInsightUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = GetSingleInsightUseCase(insightRepository: mockRepository);
  });

  final insightParams = SingleInsightParams(insightId: '');
  final insight = InsightEntity(
      id: 'id',
      title: 'title',
      content: 'content',
      topic: 'topic',
      category: 'category',
      stage: 1,
      thumbnailImage: 'thumbnailImage');

  test('should get a single insight entity from the repository', () async {
    // Arrange
    when(mockRepository.getSingleInsight(insightParms: insightParams))
        .thenAnswer((_) async => Right(insight));

    // Act
    final result = await useCase(insightParams);

    // Assert
    expect(result, Right(insight));
    verify(mockRepository.getSingleInsight(insightParms: insightParams));
    verifyNoMoreInteractions(mockRepository);
  });
}
