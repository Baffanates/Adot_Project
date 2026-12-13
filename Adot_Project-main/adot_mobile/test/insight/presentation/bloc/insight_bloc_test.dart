import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/insights/insights_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'insight_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetInsightsByTopicUseCase>()])
void main() {
  late MockGetInsightsByTopicUseCase mockGetInsightsByTopicUseCase;
  late InsightsBloc bloc;

  setUp(() {
    mockGetInsightsByTopicUseCase = MockGetInsightsByTopicUseCase();
    bloc = InsightsBloc(mockGetInsightsByTopicUseCase);
  });
  group('InsightsBloc', () {
    final getInsightsEvent = GetInsightsEvent(topicId: '');
    final reloadInsightsEvent = ReloadInsightsEvent(topicId: '');

    final TopicEntity topicEntity = TopicEntity(
        id: 'id',
        thumbnailImage: 'thumbnailImage',
        title: 'title',
        description: 'description',
        progress: 1,
        rank: 1);
    test('initial state is InsightsInitial', () {
      expect(bloc.state, InsightsInitial());
    });

    blocTest<InsightsBloc, InsightsState>(
      'emits InsightsLoaded state when GetInsightsByTopicUseCase is successful',
      build: () {
        when(mockGetInsightsByTopicUseCase(any))
            .thenAnswer((_) async => Right(topicEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(getInsightsEvent),
      expect: () => [InsightsLoading(), InsightsLoaded(topic: topicEntity)],
    );

    blocTest<InsightsBloc, InsightsState>(
      'emits InsightsLoadingFailed state when GetInsightsByTopicUseCase fails',
      build: () {
        when(mockGetInsightsByTopicUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return bloc;
      },
      act: (bloc) => bloc.add(getInsightsEvent),
      expect: () => [
        InsightsLoading(),
        InsightsLoadingFailed(errorMessage: 'Server Failure')
      ],
    );

    blocTest<InsightsBloc, InsightsState>(
      'emits InsightsLoaded state when ReloadInsightsEvent is dispatched',
      build: () {
        when(mockGetInsightsByTopicUseCase(any))
            .thenAnswer((_) async => Right(topicEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(reloadInsightsEvent),
      expect: () => [InsightsLoaded(topic: topicEntity)],
    );
    blocTest<InsightsBloc, InsightsState>(
      'emits InsightsLoadingFailed state when ReloadInsightsEvent is dispatched and GetInsightsByTopicUseCase fails',
      build: () {
        when(mockGetInsightsByTopicUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return bloc;
      },
      act: (bloc) => bloc.add(reloadInsightsEvent),
      expect: () => [InsightsLoadingFailed(errorMessage: 'Server Failure')],
    );
  });
}
