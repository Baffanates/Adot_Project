import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late ActiveChannelsUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = ActiveChannelsUseCase(insightRepository: mockRepository);
  });

  final params = ActiveChannelsParams(threshold: 10);
  final topics = <TopicModel>[]; // Mocked list of topics

  test('should get a list of topic entities from the repository', () async {
    // Arrange
    when(mockRepository.getRecentActiveChannels(activeChannelsParams: params))
        .thenAnswer((_) async => Right(topics));

    // Act
    final result = await useCase(params);

    // Assert
    expect(result, Right(topics));
    verify(
        mockRepository.getRecentActiveChannels(activeChannelsParams: params));
    verifyNoMoreInteractions(mockRepository);
  });
}
