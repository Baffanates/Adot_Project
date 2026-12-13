import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_saved_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'saved_insights_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GetSavedInsightsUseCase>(),
  MockSpec<GetSearchedInsightsUseCase>()
])
void main() {
  group('SavedInsightsBloc', () {
    late MockGetSavedInsightsUseCase getSavedInsightsUseCase;
    late MockGetSearchedInsightsUseCase getSearchedInsightsUseCase;
    late SavedInsightsBloc savedInsightsBloc;

    setUp(() {
      getSavedInsightsUseCase = MockGetSavedInsightsUseCase();
      getSearchedInsightsUseCase = MockGetSearchedInsightsUseCase();
      savedInsightsBloc = SavedInsightsBloc(
          getSavedInsightsUseCase, getSearchedInsightsUseCase);
    });

    tearDown(() {
      savedInsightsBloc.close();
    });

    test('initial state is SavedInisightsInitial', () {
      expect(savedInsightsBloc.state, SavedInisightsInitial());
    });

    blocTest<SavedInsightsBloc, SavedInisightsState>(
      'emits [SavedInsightsLoading, SavedInsightsLoaded] when GetSavedInsightsEvent is added',
      build: () {
        when(getSavedInsightsUseCase(any))
            .thenAnswer((_) async => Right(<InsightEntity>[]));
        return savedInsightsBloc;
      },
      act: (bloc) => bloc.add(GetSavedInsightsEvent()),
      expect: () => [
        SavedInsightsLoading(),
        SavedInsightsLoaded(topics: <InsightEntity>[], isSearch: false),
      ],
    );

    blocTest<SavedInsightsBloc, SavedInisightsState>(
      'emits [SavedInsightsLoading, SavedInsightsLoaded] when GetSearchedSavedInsightsEvent is added',
      build: () {
        when(getSearchedInsightsUseCase(any))
            .thenAnswer((_) async => Right(<InsightEntity>[]));
        return savedInsightsBloc;
      },
      act: (bloc) =>
          bloc.add(GetSearchedSavedInsightsEvent(searchQuery: 'query')),
      expect: () => [
        SavedInsightsLoading(),
        SavedInsightsLoaded(topics: <InsightEntity>[], isSearch: true),
      ],
    );

    blocTest<SavedInsightsBloc, SavedInisightsState>(
      'emits [SavedInsightsLoadingFailed] when GetSavedInsightsEvent is added and use case fails',
      build: () {
        when(getSavedInsightsUseCase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: 'Error')));
        return savedInsightsBloc;
      },
      act: (bloc) => bloc.add(GetSavedInsightsEvent()),
      expect: () => [
        SavedInsightsLoading(),
        SavedInsightsLoadingFailed(errorMessage: 'Error'),
      ],
    );

    blocTest<SavedInsightsBloc, SavedInisightsState>(
      'emits [SavedInsightsLoadingFailed] when GetSearchedSavedInsightsEvent is added and use case fails',
      build: () {
        when(getSearchedInsightsUseCase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: 'Error')));
        return savedInsightsBloc;
      },
      act: (bloc) =>
          bloc.add(GetSearchedSavedInsightsEvent(searchQuery: 'query')),
      expect: () => [
        SavedInsightsLoading(),
        SavedInsightsLoadingFailed(errorMessage: 'Error'),
      ],
    );
  });
}
