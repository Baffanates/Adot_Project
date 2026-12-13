import 'package:adot_doctor/features/appointment/domain/entity/all_appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_all_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
part 'fetch_all_appointments_event.dart';
part 'fetch_all_appointments_state.dart';

class FetchAllAppointmentsBloc
    extends Bloc<FetchAllAppointmentsEvent, FetchAllAppointmentsState> {
  GetAllAppointmentUseCase getAllAppointmentUseCase;

  FetchAllAppointmentsBloc(this.getAllAppointmentUseCase)
      : super(FetchAllAppointmentsInitial()) {
    on<FetchAllAppointmentsBlocEvent>((event, emit) async {
      emit(FetchAllAppointmentsLoading());

      final result = await getAllAppointmentUseCase.call(event.params);

      result.fold((l) => emit(FetchAllAppointmentsFailure()), (r) {
        return emit(FetchAllAppointmentsSuccess(r));
      });
    });
  }
}
