import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'fetch_medications_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetMedicationsUseCase>()])
void main() {
  group('FetchMedicationsBloc', () {
    late FetchMedicationsBloc fetchMedicationsBloc;
    late MockGetMedicationsUseCase mockGetMedicationUseCase;

    setUp(() {
      mockGetMedicationUseCase = MockGetMedicationsUseCase();
      fetchMedicationsBloc = FetchMedicationsBloc(mockGetMedicationUseCase);
    });

    test('initial state is FetchMedicationsInitial', () {
      expect(
          fetchMedicationsBloc.state, equals(isA<FetchMedicationsInitial>()));
    });

    blocTest<FetchMedicationsBloc, FetchMedicationsState>(
      'emits [FetchMedicationsLoading, FetchMedicationsSuccess] when successful',
      build: () {
        when(mockGetMedicationUseCase.call(any))
            .thenAnswer((_) async => Right(List<MedicationEntity>.empty()));
        return fetchMedicationsBloc;
      },
      act: (bloc) => bloc.add(FetchMedicationsBlocEvent()),
      expect: () => [
        isA<FetchMedicationsLoading>(),
        isA<FetchMedicationsSuccess>(),
      ],
    );

    blocTest<FetchMedicationsBloc, FetchMedicationsState>(
      'emits [FetchMedicationsLoading, FetchMedicationsFailure] when unsuccessful',
      build: () {
        when(mockGetMedicationUseCase.call(any)).thenAnswer(
            (_) async => Left(ServerFailure())); // Simulating a failure
        return fetchMedicationsBloc;
      },
      act: (bloc) => bloc.add(FetchMedicationsBlocEvent()),
      expect: () => [
        isA<FetchMedicationsLoading>(),
        isA<FetchMedicationsFailure>(),
      ],
    );
  });
}
