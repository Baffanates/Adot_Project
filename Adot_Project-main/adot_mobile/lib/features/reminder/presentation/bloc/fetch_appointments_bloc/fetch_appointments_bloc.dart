import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
part 'fetch_appointments_event.dart';
part 'fetch_appointments_state.dart';

class FetchAppointmentsBloc
    extends Bloc<FetchAppointmentsEvent, FetchAppointmentsState> {
  GetAppointmentUseCase getAppointmentUseCase;

  FetchAppointmentsBloc(this.getAppointmentUseCase)
      : super(FetchAppointmentsInitial()) {
    on<FetchAppointmentsBlocEvent>((event, emit) async {
      emit(FetchAppointmentsLoading());

      final result = await getAppointmentUseCase.call(NoParams());

      result.fold((l) => emit(FetchAppointmentsFailure()), (r) {
        return emit(FetchAppointmentsSuccess(r));
      });
    });
  }
}
