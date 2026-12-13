import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_all_categories_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'discover_insights_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GetAllCategoriesUseCase>(),
  MockSpec<GetSearchedInsightsUseCase>()
])
void main() {
  late MockGetAllCategoriesUseCase mockGetAllCategoriesUseCase;
  late MockGetSearchedInsightsUseCase mockGetSearchedInsightsUseCase;
  late DiscoverInsightsBloc bloc;

  setUp(() {
    mockGetAllCategoriesUseCase = MockGetAllCategoriesUseCase();
    mockGetSearchedInsightsUseCase = MockGetSearchedInsightsUseCase();
    bloc = DiscoverInsightsBloc(
        mockGetAllCategoriesUseCase, mockGetSearchedInsightsUseCase);
  });

  final tCategoryEntity = CategoryEntity(rank: 1, title: '', topics: []);
  group('DiscoverInsightsBloc', () {
    test('initial state is DiscoverInsightsBlocInitial', () {
      expect(bloc.state, DiscoverInsightsBlocInitial());
    });

    blocTest<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
      'emits DiscoverInsightsCategoriesLoaded state when GetAllCategoriesUseCase is successful',
      build: () {
        when(mockGetAllCategoriesUseCase(any))
            .thenAnswer((_) async => Right([tCategoryEntity]));
        return bloc;
      },
      act: (bloc) => bloc.add(DiscoverInsightsGetCategoriesEvent()),
      expect: () => [
        DiscoverInsightsBlocInitial(),
        DiscoverInsightsCategoriesLoaded(categoryEntity: [tCategoryEntity])
      ],
    );

    blocTest<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
      'emits DiscoverInsightsCategoriesLoadingFailed state when GetAllCategoriesUseCase fails',
      build: () {
        when(mockGetAllCategoriesUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return bloc;
      },
      act: (bloc) => bloc.add(DiscoverInsightsGetCategoriesEvent()),
      expect: () => [
        DiscoverInsightsBlocInitial(),
        isA<DiscoverInsightsCategoriesLoadingFailed>()
      ],
    );

    blocTest<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
      'emits AllSearchedInsightsLoaded state when GetSearchedInsightsUseCase is successful',
      build: () {
        when(mockGetSearchedInsightsUseCase(any))
            .thenAnswer((_) async => const Right([]));
        return bloc;
      },
      act: (bloc) => bloc.add(GetAllSearchedInsightsEvent(searchQuery: 'all')),
      expect: () => [
        AllSearchedInsightsLoading(),
        AllSearchedInsightsLoaded(insights: [])
      ],
    );

    blocTest<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
      'emits AllSearchedInsightsLoadingFailed state when GetSearchedInsightsUseCase fails',
      build: () {
        when(mockGetSearchedInsightsUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return bloc;
      },
      act: (bloc) =>
          bloc.add(GetAllSearchedInsightsEvent(searchQuery: 'query')),
      expect: () => [
        AllSearchedInsightsLoading(),
        isA<AllSearchedInsightsLoadingFailed>()
      ],
    );

    blocTest<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
      'emits DiscoverInsightsCategoriesLoaded state when DiscoverInsightsReloadCategoriesEvent is dispatched',
      build: () {
        when(mockGetAllCategoriesUseCase(any))
            .thenAnswer((_) async => Right([tCategoryEntity]));
        return bloc;
      },
      act: (bloc) => bloc.add(DiscoverInsightsReloadCategoriesEvent()),
      expect: () => [
        DiscoverInsightsCategoriesLoaded(categoryEntity: [tCategoryEntity])
      ],
    );
  });
}
