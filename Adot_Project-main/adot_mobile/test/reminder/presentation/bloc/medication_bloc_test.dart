import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'medication_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<AddMedicationUsecase>(),
  MockSpec<EditMedicationUsecase>(),
  MockSpec<DeleteMedicationUsecase>(),
])
void main() {
  group('MedicationBloc', () {
    late MockAddMedicationUsecase mockAddMedicationUsecase;
    late MockEditMedicationUsecase mockEditMedicationUsecase;
    late MockDeleteMedicationUsecase mockDeleteMedicationUsecase;
    late MedicationBloc medicationBloc;

    setUp(() {
      mockAddMedicationUsecase = MockAddMedicationUsecase();
      mockEditMedicationUsecase = MockEditMedicationUsecase();
      mockDeleteMedicationUsecase = MockDeleteMedicationUsecase();
      medicationBloc = MedicationBloc(
        mockAddMedicationUsecase,
        mockEditMedicationUsecase,
        mockDeleteMedicationUsecase,
      );
    });

    test('initial state is MedicationBlocInitial', () {
      expect(medicationBloc.state, equals(isA<MedicationBlocInitial>()));
    });
    final medication = MedicationParams(
        name: 'name',
        type: 'type',
        dosage: 'dosage',
        time: DateTime.now(),
        mealTime: 'mealTime',
        frequency: MedicationFrequency.every12Hours,
        reminder: MedicationReminder.hour1,
        startDate: DateTime.now());
    group('AddMedicationBlocEvent', () {
      blocTest<MedicationBloc, MedicationBlocState>(
        'emits [MedicationBlocLoading, MedicationBlocSuccess] '
        'when AddMedicationBlocEvent is added',
        build: () => medicationBloc,
        act: (bloc) async {
          when(mockAddMedicationUsecase.call(any))
              .thenAnswer((_) async => Right(null));
          bloc.add(AddMedicationBlocEvent(medication));
        },
        expect: () => [
          isA<MedicationBlocLoading>(),
          isA<MedicationBlocSuccess>(),
        ],
      );

      blocTest<MedicationBloc, MedicationBlocState>(
        'emits [MedicationBlocLoading, MedicationBlocError] '
        'when AddMedicationBlocEvent is added and fails',
        build: () => medicationBloc,
        act: (bloc) async {
          when(mockAddMedicationUsecase.call(any))
              .thenAnswer((_) async => Left(ServerFailure()));
          bloc.add(AddMedicationBlocEvent(medication));
        },
        expect: () => [
          isA<MedicationBlocLoading>(),
          isA<MedicationBlocError>(),
        ],
      );
    });

    group('EditMedicationBlocEvent', () {
      blocTest<MedicationBloc, MedicationBlocState>(
        'emits [MedicationBlocLoading, MedicationBlocSuccess] '
        'when EditMedicationBlocEvent is added',
        build: () => medicationBloc,
        act: (bloc) async {
          when(mockEditMedicationUsecase.call(any))
              .thenAnswer((_) async => Right(null));
          bloc.add(EditMedicationBlocEvent(medication));
        },
        expect: () => [
          isA<MedicationBlocLoading>(),
          isA<MedicationBlocSuccess>(),
        ],
      );

      blocTest<MedicationBloc, MedicationBlocState>(
        'emits [MedicationBlocLoading, MedicationBlocError] '
        'when EditMedicationBlocEvent is added and fails',
        build: () => medicationBloc,
        act: (bloc) async {
          when(mockEditMedicationUsecase.call(any))
              .thenAnswer((_) async => Left(ServerFailure()));
          bloc.add(EditMedicationBlocEvent(medication));
        },
        expect: () => [
          isA<MedicationBlocLoading>(),
          isA<MedicationBlocError>(),
        ],
      );
    });

    group('DeleteMedicationBlocEvent', () {
      final deleteMedicationParams = DeleteMedicationParam(id: 'id');

      blocTest<MedicationBloc, MedicationBlocState>(
        'emits [MedicationBlocLoading, MedicationBlocSuccess] '
        'when DeleteMedicationBlocEvent is added',
        build: () => medicationBloc,
        act: (bloc) async {
          when(mockDeleteMedicationUsecase.call(any))
              .thenAnswer((_) async => Right(null));
          bloc.add(DeleteMedicationBlocEvent(deleteMedicationParams));
        },
        expect: () => [
          isA<MedicationBlocLoading>(),
          isA<MedicationBlocSuccess>(),
        ],
      );

      blocTest<MedicationBloc, MedicationBlocState>(
        'emits [MedicationBlocLoading, MedicationBlocError] '
        'when DeleteMedicationBlocEvent is added and fails',
        build: () => medicationBloc,
        act: (bloc) async {
          when(mockDeleteMedicationUsecase.call(any))
              .thenAnswer((_) async => Left(ServerFailure()));
          bloc.add(DeleteMedicationBlocEvent(deleteMedicationParams));
        },
        expect: () => [
          isA<MedicationBlocLoading>(),
          isA<MedicationBlocError>(),
        ],
      );
    });
  });
}
