import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';

import 'fetch_appointments_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetAppointmentUseCase>()])
void main() {
  group('FetchAppointmentsBloc', () {
    late FetchAppointmentsBloc fetchAppointmentsBloc;
    late MockGetAppointmentUseCase mockGetAppointmentUseCase;

    setUp(() {
      mockGetAppointmentUseCase = MockGetAppointmentUseCase();
      fetchAppointmentsBloc = FetchAppointmentsBloc(mockGetAppointmentUseCase);
    });

    blocTest<FetchAppointmentsBloc, FetchAppointmentsState>(
      'emits [FetchAppointmentsLoading, FetchAppointmentsSuccess] when appointments are fetched successfully',
      build: () {
        when(mockGetAppointmentUseCase.call(any)).thenAnswer(
            (_) async => Right([])); // Provide sample appointment data
        return fetchAppointmentsBloc;
      },
      act: (bloc) => bloc.add(FetchAppointmentsBlocEvent()),
      expect: () => [
        isA<FetchAppointmentsLoading>(),
        isA<FetchAppointmentsSuccess>(),
      ],
    );

    blocTest<FetchAppointmentsBloc, FetchAppointmentsState>(
      'emits [FetchAppointmentsLoading, FetchAppointmentsFailure] when fetching appointments fails',
      build: () {
        when(mockGetAppointmentUseCase.call(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return fetchAppointmentsBloc;
      },
      act: (bloc) => bloc.add(FetchAppointmentsBlocEvent()),
      expect: () => [
        isA<FetchAppointmentsLoading>(),
        isA<FetchAppointmentsFailure>(),
      ],
    );
  });
}
