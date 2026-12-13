import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:bloc_test/bloc_test.dart';

import 'did_you_know_previous_bloc_test.mocks.dart';

void main() {
  late DidYouKnowBloc didYouKnowBloc;
  late MockGetDidYouKnowByDayUsecase mockGetDidYouKnowByDayUsecase;
  late MockGetDidYouKnowUsecase mockGetDidYouKnowUsecase;

  setUp(() {
    mockGetDidYouKnowByDayUsecase = MockGetDidYouKnowByDayUsecase();
    mockGetDidYouKnowUsecase = MockGetDidYouKnowUsecase();
    didYouKnowBloc = DidYouKnowBloc(
      getDidYouKnowByDayUsecase: mockGetDidYouKnowByDayUsecase,
      getDidYouKnowUsecase: mockGetDidYouKnowUsecase,
    );
  });

  group('DidYouKnowBloc', () {
    final tDidYouKnow = DidYouKnowEntity(
        category: 'category', trimester: 1, day: 1, text: 'text');
    final tErrorMessage = 'Test error message';

    blocTest<DidYouKnowBloc, DidYouKnowState>(
      'emits [DidYouKnowLoading, DidYouKnowSuccessState] '
      'when DidYouKnowEventLoad is added',
      build: () {
        when(mockGetDidYouKnowUsecase(any))
            .thenAnswer((_) async => Right(tDidYouKnow));
        return didYouKnowBloc;
      },
      act: (bloc) => bloc.add(DidYouKnowEventLoad()),
      expect: () => [
        isA<DidYouKnowLoading>(),
        isA<DidYouKnowSuccessState>(),
      ],
    );

    blocTest<DidYouKnowBloc, DidYouKnowState>(
      'emits [DidYouKnowLoading, DidYouKnowErrorState] '
      'when DidYouKnowEventLoad is added and there is an error',
      build: () {
        when(mockGetDidYouKnowUsecase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: tErrorMessage)));
        return didYouKnowBloc;
      },
      act: (bloc) => bloc.add(DidYouKnowEventLoad()),
      expect: () => [
        isA<DidYouKnowLoading>(),
        isA<DidYouKnowErrorState>(),
      ],
    );
  });
}
