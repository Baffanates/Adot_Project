import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/mark_as_read_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/save_insight_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'single_insight_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GetSingleInsightUseCase>(),
  MockSpec<SaveInsightUsecase>(),
  MockSpec<MarkAsReadUseCase>(),
])
void main() {
  late MockGetSingleInsightUseCase mockGetSingleInsightUseCase;
  late MockSaveInsightUsecase mockSaveInsightUsecase;
  late MockMarkAsReadUseCase mockMarkAsReadUseCase;
  late SingleInsightBloc bloc;

  setUp(() {
    mockGetSingleInsightUseCase = MockGetSingleInsightUseCase();
    mockSaveInsightUsecase = MockSaveInsightUsecase();
    mockMarkAsReadUseCase = MockMarkAsReadUseCase();
    bloc = SingleInsightBloc(
      mockGetSingleInsightUseCase,
      mockSaveInsightUsecase,
      mockMarkAsReadUseCase,
    );
  });

  final tInsightEntity = InsightEntity(
    id: '1',
    category: 'Category',
    content: 'Insight content',
    isSaved: false,
    reviewer: 'Reviewer',
    stage: 1,
    thumbnailImage: 'Thumbnail',
    title: 'Insight Title',
    topic: 'Topic',
    nextInsights: [],
    isRead: false,
  );

  final SingleInsightLoaded tLoadedState = SingleInsightLoaded(
    id: '1',
    category: 'Category',
    content: 'Insight content',
    isSaved: false,
    reviewer: 'Reviewer',
    stage: 1,
    thumbnailImage: 'Thumbnail',
    title: 'Insight Title',
    topic: 'Topic',
    nextInsights: [],
    isRead: false,
  );

  group('SingleInsightBloc', () {
    test('initial state is SingleInsightInitial', () {
      expect(bloc.state, SingleInsightInitial());
    });

    blocTest<SingleInsightBloc, SingleInsightState>(
      'emits SingleInsightLoaded state when GetSingleInsightEvent is added',
      build: () {
        when(mockGetSingleInsightUseCase(any))
            .thenAnswer((_) async => Right(tInsightEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(GetSingleInsightEvent(insightId: '1')),
      expect: () => [SingleInsightLoading(), tLoadedState],
    );

    blocTest<SingleInsightBloc, SingleInsightState>(
      'emits MarkAsSavedSuccessState state when SaveSingleInsightEvent is added',
      build: () {
        when(mockSaveInsightUsecase(any))
            .thenAnswer((_) async => const Right(null));
        return bloc;
      },
      seed: () => tLoadedState,
      act: (bloc) => {bloc, bloc.add(SaveSingleInsightEvent(insightId: '1'))},
      expect: () => [
        tLoadedState.copyWith(isSaved: true),
        MarkAsSavedSuccessState(),
        tLoadedState.copyWith(isSaved: true),
      ],
    );

    blocTest<SingleInsightBloc, SingleInsightState>(
      'emits MarkAsReadSuccessState state when MarkAsReadInsightEvent is added',
      build: () {
        when(mockMarkAsReadUseCase(any))
            .thenAnswer((_) async => const Right(null));
        return bloc;
      },
      act: (bloc) => bloc.add(MarkAsReadInsightEvent(insightId: '1')),
      seed: () => tLoadedState,
      expect: () => [
        tLoadedState.copyWith(isRead: true),
        MarkAsReadSuccessState(),
        tLoadedState.copyWith(isRead: true),
      ],
    );
  });
}
