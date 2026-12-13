import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_by_day_usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_usecase.dart';
import 'package:bloc_test/bloc_test.dart';

import 'did_you_know_previous_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GetDidYouKnowByDayUsecase>(),
  MockSpec<GetDidYouKnowUsecase>(),
])
void main() {
  late DidYouKnowPreviousBloc didYouKnowPreviousBloc;
  late MockGetDidYouKnowByDayUsecase mockGetDidYouKnowByDayUsecase;
  late MockGetDidYouKnowUsecase mockGetDidYouKnowUsecase;

  setUp(() {
    mockGetDidYouKnowByDayUsecase = MockGetDidYouKnowByDayUsecase();
    mockGetDidYouKnowUsecase = MockGetDidYouKnowUsecase();
    didYouKnowPreviousBloc = DidYouKnowPreviousBloc(
      getDidYouKnowByDayUsecase: mockGetDidYouKnowByDayUsecase,
      getDidYouKnowUsecase: mockGetDidYouKnowUsecase,
    );
  });

  group('DidYouKnowPreviousBloc', () {
    final tDidYouKnow = DidYouKnowEntity(
      category: 'category',
      trimester: 1,
      day: 1,
      text: 'text',
    );
    final tErrorMessage = 'Test error message';

    blocTest<DidYouKnowPreviousBloc, DidYouKnowPreviousState>(
      'emits [DidYouKnowPreviousLoading, DidYouKnowPreviousSuccessState] '
      'when DidYouKnowEventByDay is added',
      build: () {
        when(mockGetDidYouKnowByDayUsecase(any))
            .thenAnswer((_) async => Right(tDidYouKnow));
        return didYouKnowPreviousBloc;
      },
      act: (bloc) => bloc.add(DidYouKnowEventByDay(8)),
      expect: () => [
        isA<DidYouKnowPreviousLoading>(),
        isA<DidYouKnowPreviousSuccessState>(),
      ],
    );

    blocTest<DidYouKnowPreviousBloc, DidYouKnowPreviousState>(
      'emits [DidYouKnowPreviousLoading, DidYouKnowPreviousSuccessState] '
      'when DidYouKnowEventByCurrentDay is added',
      build: () {
        when(mockGetDidYouKnowUsecase(any))
            .thenAnswer((_) async => Right(tDidYouKnow));
        return didYouKnowPreviousBloc;
      },
      act: (bloc) => bloc.add(DidYouKnowEventByCurrentDay()),
      expect: () => [
        isA<DidYouKnowPreviousLoading>(),
        isA<DidYouKnowPreviousSuccessState>(),
      ],
    );

    blocTest<DidYouKnowPreviousBloc, DidYouKnowPreviousState>(
      'emits [DidYouKnowPreviousLoading, DidYouKnowPreviousErrorState] '
      'when DidYouKnowEventByDay is added and there is an error',
      build: () {
        when(mockGetDidYouKnowByDayUsecase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: tErrorMessage)));
        return didYouKnowPreviousBloc;
      },
      act: (bloc) => bloc.add(DidYouKnowEventByDay(8)),
      expect: () => [
        isA<DidYouKnowPreviousLoading>(),
      ],
    );

    blocTest<DidYouKnowPreviousBloc, DidYouKnowPreviousState>(
      'emits [DidYouKnowPreviousLoading, DidYouKnowPreviousErrorState] '
      'when DidYouKnowEventByCurrentDay is added and there is an error',
      build: () {
        when(mockGetDidYouKnowUsecase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: tErrorMessage)));
        return didYouKnowPreviousBloc;
      },
      act: (bloc) => bloc.add(DidYouKnowEventByCurrentDay()),
      expect: () => [
        isA<DidYouKnowPreviousLoading>(),
        isA<DidYouKnowPreviousErrorState>(),
      ],
    );
  });
}
