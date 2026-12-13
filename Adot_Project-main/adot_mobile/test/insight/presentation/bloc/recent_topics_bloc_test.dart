import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/recent_topics/recent_topics_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'recent_topics_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ActiveChannelsUseCase>()])
void main() {
  late MockActiveChannelsUseCase activeChannelsUseCase;
  late RecentTopicsBloc recentTopicsBloc;

  setUp(() {
    activeChannelsUseCase = MockActiveChannelsUseCase();
    recentTopicsBloc = RecentTopicsBloc(activeChannelsUseCase);
  });

  tearDown(() {
    recentTopicsBloc.close();
  });
  group('RecentTopicsBloc', () {
    test('initial state is RecentTopicsInitial', () {
      expect(recentTopicsBloc.state, RecentTopicsInitial());
    });

    blocTest<RecentTopicsBloc, RecentTopicsState>(
      'emits [RecentTopicsLoading, RecentTopicsLoaded] when LoadRecentTopicsEvent is added',
      build: () {
        when(activeChannelsUseCase(any))
            .thenAnswer((_) async => const Right(<TopicEntity>[]));
        return recentTopicsBloc;
      },
      act: (bloc) => bloc.add(LoadRecentTopicsEvent()),
      expect: () => [
        RecentTopicsLoading(),
        RecentTopicsLoaded(topics: <TopicEntity>[]),
      ],
    );

    blocTest<RecentTopicsBloc, RecentTopicsState>(
      'emits [RecentTopicsLoaded] when UpdateRecentTopicsEvent is added',
      build: () {
        when(activeChannelsUseCase(any))
            .thenAnswer((_) async => const Right(<TopicEntity>[]));
        return recentTopicsBloc;
      },
      act: (bloc) => bloc.add(UpdateRecentTopicsEvent()),
      expect: () => [
        RecentTopicsLoaded(topics: <TopicEntity>[]),
      ],
    );

    blocTest<RecentTopicsBloc, RecentTopicsState>(
      'emits [RecentTopicsLoadingFailed] when LoadRecentTopicsEvent is added and use case fails',
      build: () {
        when(activeChannelsUseCase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: 'Error')));
        return recentTopicsBloc;
      },
      act: (bloc) => bloc.add(LoadRecentTopicsEvent()),
      expect: () => [
        RecentTopicsLoading(),
        RecentTopicsLoadingFailed(errorMessage: 'Error'),
      ],
    );
  });
}
