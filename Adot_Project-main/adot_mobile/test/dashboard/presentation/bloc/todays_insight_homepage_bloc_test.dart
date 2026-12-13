import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_todays_insights_usecase.dart';
import 'package:bloc_test/bloc_test.dart';

import '../../../insight/presentation/bloc/todays_insights_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetTodaysInsightsUseCase>()])

void main() {
  late TodaysInsightHomepageBloc todaysInsightHomepageBloc;
  late MockGetTodaysInsightsUseCase mockGetTodaysInsightsUseCase;

  setUp(() {
    mockGetTodaysInsightsUseCase = MockGetTodaysInsightsUseCase();
    todaysInsightHomepageBloc =
        TodaysInsightHomepageBloc(mockGetTodaysInsightsUseCase);
  });

  group('TodaysInsightHomepageBloc', () {
    final tInsights = <InsightEntity>[];
    final tErrorMessage = 'Test error message';

    blocTest<TodaysInsightHomepageBloc, TodaysInsightHomepageState>(
      'emits [TodaysInsightHomepageLoading, TodaysInsightHomepageLoaded] '
      'when GetTodaysInsightHomepage is added',
      build: () {
        when(mockGetTodaysInsightsUseCase(any))
            .thenAnswer((_) async => Right(tInsights));
        return todaysInsightHomepageBloc;
      },
      act: (bloc) => bloc.add(GetTodaysInsightHomepage()),
      expect: () => [
        isA<TodaysInsightHomepageLoading>(),
        isA<TodaysInsightHomepageLoaded>(),
      ],
    );

    blocTest<TodaysInsightHomepageBloc, TodaysInsightHomepageState>(
      'emits [TodaysInsightHomepageLoading, TodaysInsightHomepageLoadingFailed] '
      'when GetTodaysInsightHomepage is added and there is an error',
      build: () {
        when(mockGetTodaysInsightsUseCase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: tErrorMessage)));
        return todaysInsightHomepageBloc;
      },
      act: (bloc) => bloc.add(GetTodaysInsightHomepage()),
      expect: () => [
        isA<TodaysInsightHomepageLoading>(),
        isA<TodaysInsightHomepageLoadingFailed>(),
      ],
    );
  });
}
