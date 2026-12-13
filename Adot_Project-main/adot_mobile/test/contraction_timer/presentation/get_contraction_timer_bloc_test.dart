import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_contraction_timer_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetContractionTimersUseCase>()])
void main() {
  group('GetContractionTimersBloc', () {
    late GetContractionTimersBloc bloc;
    late MockGetContractionTimersUseCase mockGetContractionTimersUseCase;

    setUp(() {
      mockGetContractionTimersUseCase = MockGetContractionTimersUseCase();
      bloc = GetContractionTimersBloc(mockGetContractionTimersUseCase);
    });

    test('initial state should be GetContractionTimersInitial', () {
      expect(bloc.state, isA<GetContractionTimersInitial>());
    });

    blocTest<GetContractionTimersBloc, GetContractionTimersState>(
      'emits [GetContractionTimersLoading, GetContractionTimersLoaded] when GetContractionTimersEvent is added',
      build: () {
        when(mockGetContractionTimersUseCase(any)).thenAnswer(
          (_) async => Right([]),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(GetContractionTimersEvent()),
      expect: () => [
        isA<GetContractionTimersLoading>(),
        isA<GetContractionTimersLoaded>(),
      ],
    );

    blocTest<GetContractionTimersBloc, GetContractionTimersState>(
      'emits [GetContractionTimersLoading, GetContractionTimersLoadingFailed] when GetContractionTimersEvent is added and use case fails',
      build: () {
        when(mockGetContractionTimersUseCase(any)).thenAnswer(
          (_) async => Left(ServerFailure()), // Assuming a failure here
        );
        return bloc;
      },
      act: (bloc) => bloc.add(GetContractionTimersEvent()),
      expect: () => [
        isA<GetContractionTimersLoading>(),
        isA<GetContractionTimersLoadingFailed>(),
      ],
    );
  });
}
