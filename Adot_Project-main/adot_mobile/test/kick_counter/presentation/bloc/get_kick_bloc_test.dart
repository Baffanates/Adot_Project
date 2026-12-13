import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_kick_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetKickListUsecase>()])
void main() {
  late MockGetKickListUsecase mockGetKickListUsecase;
  late GetAllkicksBloc getKicks;

  setUp(() {
    mockGetKickListUsecase = MockGetKickListUsecase();
    getKicks = GetAllkicksBloc(getKickListUsecase: mockGetKickListUsecase);
  });

  test('initial state should be get all list initiall state', () {
    expect(getKicks.state, GetAllkicksInitial());
  });
  blocTest<GetAllkicksBloc, GetAllkicksState>(
      'emit [get bloc success state] when getAllKicks called',
      build: () {
        when(mockGetKickListUsecase(any))
            .thenAnswer((realInvocation) async => Right([]));
        return getKicks;
      },
      act: (bloc) => bloc.add(GetAllKicksListEvent()),
      expect: () => [GetAllkicksSuccessState(kicks: <KickEntity>[])]);

  blocTest<GetAllkicksBloc, GetAllkicksState>(
      'emit [get bloc failed state] when getAllKicks called',
      build: () {
        when(mockGetKickListUsecase(any))
            .thenAnswer((realInvocation) async => Left(ServerFailure()));
        return getKicks;
      },
      act: (bloc) => bloc.add(GetAllKicksListEvent()),
      expect: () => [GetAllkicksErrorState()]);
}
