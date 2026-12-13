import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/update_checklist_usecase.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:bloc_test/bloc_test.dart';

import 'appointment_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<AddAppointmentUsecase>(),
  MockSpec<EditAppointmentUsecase>(),
  MockSpec<DeleteAppointmentUsecase>(),
  MockSpec<UpdateChecklistUsecase>()
])
void main() {
  group('AppointmentBloc', () {
    late AppointmentBloc appointmentBloc;
    late MockAddAppointmentUsecase mockAddAppointmentUsecase;
    late MockEditAppointmentUsecase mockEditAppointmentUsecase;
    late MockDeleteAppointmentUsecase mockDeleteAppointmentUsecase;
    late MockUpdateChecklistUsecase mockUpdateChecklistUsecase;

    setUp(() {
      mockAddAppointmentUsecase = MockAddAppointmentUsecase();
      mockEditAppointmentUsecase = MockEditAppointmentUsecase();
      mockDeleteAppointmentUsecase = MockDeleteAppointmentUsecase();
      mockUpdateChecklistUsecase = MockUpdateChecklistUsecase();
      appointmentBloc = AppointmentBloc(
        mockAddAppointmentUsecase,
        mockEditAppointmentUsecase,
        mockDeleteAppointmentUsecase,
        mockUpdateChecklistUsecase,
      );
    });

    final tAppointmentParams = AppointmentParams(
      checklist: [],
      date: DateTime.now(),
      description: 'description',
      frequency: AppointmentFrequency.every2Days,
      id: '1',
      reminder: AppointmentReminder.hour1,
      time: DateTime.now(),
      title: 'title',
    );

    final tCheckListParams = CheckListParams(
      appointmentId: '1',
      checklistItemId: '1',
      completed: true,
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'addAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocSuccess] when add appointment is successful',
      build: () {
        when(mockAddAppointmentUsecase.call(any))
            .thenAnswer((_) async => Right(null));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(AddAppointmentBlocEvent(tAppointmentParams)),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocSuccess>(),
      ],
    );

    // addAppointmentEvent Failed state
    blocTest<AppointmentBloc, AppointmentBlocState>(
      'addAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocError] when add appointment fails',
      build: () {
        when(mockAddAppointmentUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(AddAppointmentBlocEvent(tAppointmentParams)),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocError>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'editAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocSuccess] when edit appointment is successful',
      build: () {
        when(mockEditAppointmentUsecase.call(any))
            .thenAnswer((_) async => Right(null));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(EditAppointmentBlocEvent(tAppointmentParams)),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocSuccess>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'editAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocError] when edit appointment fails',
      build: () {
        when(mockEditAppointmentUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(EditAppointmentBlocEvent(tAppointmentParams)),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocError>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'deleteAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocSuccess] when delete appointment is successful',
      build: () {
        when(mockDeleteAppointmentUsecase.call(any))
            .thenAnswer((_) async => Right(null));
        return appointmentBloc;
      },
      act: (bloc) =>
          bloc.add(DeleteAppointmentBlocEvent(DeleteAppointmentParam(id: '1'))),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocSuccess>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'deleteAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocError] when delete appointment fails',
      build: () {
        when(mockDeleteAppointmentUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) =>
          bloc.add(DeleteAppointmentBlocEvent(DeleteAppointmentParam(id: '1'))),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocError>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'updateChecklistEvent emits AppointmentBlocSuccess when update checklist is successful',
      build: () {
        when(mockUpdateChecklistUsecase.call(any))
            .thenAnswer((_) async => Right(null));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(UpdateChecklistBlocEvent(tCheckListParams)),
      expect: () => [
        isA<AppointmentBlocSuccess>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'addAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocError] when add appointment fails',
      build: () {
        when(mockAddAppointmentUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(AddAppointmentBlocEvent(tAppointmentParams)),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocError>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'editAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocError] when edit appointment fails',
      build: () {
        when(mockEditAppointmentUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(EditAppointmentBlocEvent(tAppointmentParams)),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocError>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'deleteAppointmentEvent emits [AppointmentBlocLoading, AppointmentBlocError] when delete appointment fails',
      build: () {
        when(mockDeleteAppointmentUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) =>
          bloc.add(DeleteAppointmentBlocEvent(DeleteAppointmentParam(id: '1'))),
      expect: () => [
        isA<AppointmentBlocLoading>(),
        isA<AppointmentBlocError>(),
      ],
    );

    blocTest<AppointmentBloc, AppointmentBlocState>(
      'updateChecklistEvent emits AppointmentBlocError when update checklist fails',
      build: () {
        when(mockUpdateChecklistUsecase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return appointmentBloc;
      },
      act: (bloc) => bloc.add(UpdateChecklistBlocEvent(tCheckListParams)),
      expect: () => [
        isA<AppointmentBlocError>(),
      ],
    );
  });
}
