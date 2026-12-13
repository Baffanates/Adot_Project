import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_todays_insights_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'todays_insights_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GetTodaysInsightsUseCase>(),
  MockSpec<GetSearchedInsightsUseCase>()
])
void main() {
  late MockGetTodaysInsightsUseCase mockGetTodaysInsightsUseCase;
  late MockGetSearchedInsightsUseCase mockGetSearchedInsightsUseCase;
  late TodaysInsightsBloc bloc;

  setUp(() {
    mockGetTodaysInsightsUseCase = MockGetTodaysInsightsUseCase();
    mockGetSearchedInsightsUseCase = MockGetSearchedInsightsUseCase();
    bloc = TodaysInsightsBloc(
        mockGetTodaysInsightsUseCase, mockGetSearchedInsightsUseCase);
  });

  final tInsightEntity = InsightEntity(
      id: 'id',
      title: 'title',
      content: 'content',
      topic: 'topic',
      category: 'category',
      stage: 1,
      thumbnailImage: 'thumbnailImage');

  group('TodaysInsightsBloc', () {
    test('initial state is TodaysInsightsInitial', () {
      expect(bloc.state, TodaysInsightsInitial());
    });

    blocTest<TodaysInsightsBloc, TodaysInsightsState>(
      'emits TodaysInsightssLoaded state when GetTodaysInsightsUseCase is successful',
      build: () {
        when(mockGetTodaysInsightsUseCase(any))
            .thenAnswer((_) async => Right([tInsightEntity]));
        return bloc;
      },
      act: (bloc) => bloc.add(GetTodaysInsightsEvent()),
      expect: () => [
        TodaysInsightssLoading(),
        TodaysInsightssLoaded(insights: [tInsightEntity], isSearch: false)
      ],
    );

    blocTest<TodaysInsightsBloc, TodaysInsightsState>(
      'emits TodaysInsightssLoadingFailed state when GetTodaysInsightsUseCase fails',
      build: () {
        when(mockGetTodaysInsightsUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return bloc;
      },
      act: (bloc) => bloc.add(GetTodaysInsightsEvent()),
      expect: () =>
          [TodaysInsightssLoading(), isA<TodaysInsightssLoadingFailed>()],
    );

    blocTest<TodaysInsightsBloc, TodaysInsightsState>(
      'emits TodaysInsightssLoaded state when GetSearchedInsightsUseCase is successful',
      build: () {
        when(mockGetSearchedInsightsUseCase(any))
            .thenAnswer((_) async => const Right([]));
        return bloc;
      },
      act: (bloc) =>
          bloc.add(GetTodaysSearchedInsightsEvent(searchQuery: 'query')),
      expect: () => [
        TodaysInsightssLoading(),
        TodaysInsightssLoaded(insights: [], isSearch: true)
      ],
    );

    blocTest<TodaysInsightsBloc, TodaysInsightsState>(
      'emits TodaysInsightssLoadingFailed state when GetSearchedInsightsUseCase fails',
      build: () {
        when(mockGetSearchedInsightsUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return bloc;
      },
      act: (bloc) =>
          bloc.add(GetTodaysSearchedInsightsEvent(searchQuery: 'query')),
      expect: () =>
          [TodaysInsightssLoading(), isA<TodaysInsightssLoadingFailed>()],
    );
  });
}
