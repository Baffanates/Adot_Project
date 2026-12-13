import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late GetInsightsByTopicUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = GetInsightsByTopicUseCase(insightRepository: mockRepository);
  });

  final params = InsightParms(topidId: 'topic_id');
  final topic = TopicModel(
    id: 'topic_id',
    description: 'topic_description',
    insights: [],
    progress: 1,
    rank: 1,
    thumbnailImage: '',
    title: 'topic_title',
  );

  test('should get a topic entity from the repository', () async {
    // Arrange
    when(mockRepository.getInsightsByTopic(insightParms: params))
        .thenAnswer((_) async => Right(topic));

    // Act
    final result = await useCase(params);

    // Assert
    expect(result, Right(topic));
    verify(mockRepository.getInsightsByTopic(insightParms: params));
    verifyNoMoreInteractions(mockRepository);
  });
}
