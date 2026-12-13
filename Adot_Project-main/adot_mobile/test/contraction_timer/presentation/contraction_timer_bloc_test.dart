import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contraction_timer/contraction_timer_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'contraction_timer_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SaveContractionTimerUseCase>()])
void main() {
  group('ContractionTimerBloc', () {
    late ContractionTimerBloc bloc;
    late MockSaveContractionTimerUseCase mockSaveContractionTimerUseCase;

    setUp(() {
      mockSaveContractionTimerUseCase = MockSaveContractionTimerUseCase();
      bloc = ContractionTimerBloc(mockSaveContractionTimerUseCase);
    });

    test('initial state should be ContractionTimerInitial', () {
      expect(bloc.state, isA<ContractionTimerInitial>());
    });

    blocTest<ContractionTimerBloc, ContractionTimerState>(
      'emits [ContractionTimerSaving, ContractionTimerSaved] when SaveContractionTimerEvent is added',
      build: () {
        when(mockSaveContractionTimerUseCase(any)).thenAnswer(
          (_) async => Right(null),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(SaveContractionTimerEvent(contractionTimers: [])),
      expect: () => [
        isA<ContractionTimerSaving>(),
        isA<ContractionTimerSaved>(),
      ],
    );

    blocTest<ContractionTimerBloc, ContractionTimerState>(
      'emits [ContractionTimerSaving, ContractionTimerSavingFailed] when SaveContractionTimerEvent is added and use case fails',
      build: () {
        when(mockSaveContractionTimerUseCase(any)).thenAnswer(
          (_) async => Left(ServerFailure()), // Assuming a failure here
        );
        return bloc;
      },
      act: (bloc) => bloc.add(SaveContractionTimerEvent(contractionTimers: [])),
      expect: () => [
        isA<ContractionTimerSaving>(),
        isA<ContractionTimerSavingFailed>(),
      ],
    );
  });
}
