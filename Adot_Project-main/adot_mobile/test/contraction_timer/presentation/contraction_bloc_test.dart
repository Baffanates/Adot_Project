import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contractions/contractions_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:test/test.dart';

import 'contraction_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SaveContractionTimerUseCase>()])
void main() {
  group('ContractionsBloc', () {
    late ContractionsBloc contractionsBloc;
    late MockSaveContractionTimerUseCase mockSaveContractionTimerUseCase;

    setUp(() {
      mockSaveContractionTimerUseCase = MockSaveContractionTimerUseCase();
      contractionsBloc = ContractionsBloc(mockSaveContractionTimerUseCase);
    });

    tearDown(() {
      contractionsBloc.close();
    });

    test('initial state is ContractionsInitial', () {
      expect(contractionsBloc.state, ContractionsInitial());
    });

    blocTest<ContractionsBloc, ContractionsState>(
      'emits [ContractionsLoaded] when InitalizeContractionsEvent is added',
      build: () => contractionsBloc,
      act: (bloc) => bloc.add(InitalizeContractionsEvent()),
      expect: () => [isA<ContractionsLoaded>()],
    );
  });
}
