import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/add_kick_usecase.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/kick_counter/kick_counter_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'kick_counter_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AddKickUsecase>()])
void main() {
  late KickCounterBloc kickBloc;
  late MockAddKickUsecase mockAddKickUsecase;

  setUp(() {
    mockAddKickUsecase = MockAddKickUsecase();
    kickBloc = KickCounterBloc(addKickUsecase: mockAddKickUsecase);
  });

  group('addkick bloc', () {
    AddKickParam kickParam = AddKickParam(kickCount: 10);
    KickEntity kickEntity = KickEntity(count: 10);
    test('initial state should be kickCounterInitialState', () {
      expect(kickBloc.state, equals(KickCounterInitial()));
    });
    blocTest<KickCounterBloc, KickCounterState>(
        'emits [kick loading state,kick success state] when add kick usecase succeeds',
        build: () {
          when(mockAddKickUsecase(any))
              .thenAnswer((realInvocation) async => Right(kickEntity));
          return kickBloc;
        },
        act: (bloc) => bloc.add(KickCounterAddedEvent(kickCount: 10)),
        expect: () => [
              KickCounterLoadingstate(),
              KickCounterSuccessState(kickEntities: kickEntity)
            ]);

    blocTest<KickCounterBloc, KickCounterState>(
        'emits [kick loading state,kick Error state] when add kick usecase succeeds',
        build: () {
          when(mockAddKickUsecase(any))
              .thenAnswer((realInvocation) async => Left(ServerFailure()));
          return kickBloc;
        },
        act: (bloc) => bloc.add(KickCounterAddedEvent(kickCount: 10)),
        expect: () => [KickCounterLoadingstate(), KickCounterErrorState()]);
  });
}
