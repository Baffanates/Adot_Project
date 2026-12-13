import 'package:adot_doctor/features/appointment/data/model/appointment_model.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:meta/meta.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
part 'fetch_appointments_event.dart';
part 'fetch_appointments_state.dart';

EventTransformer<E> throttleDroppablePost<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class FetchAppointmentsBloc
    extends Bloc<FetchAppointmentsEvent, FetchAppointmentsState> {
  GetAppointmentUseCase getAppointmentUseCase;

  FetchAppointmentsBloc(this.getAppointmentUseCase)
      : super(FetchAppointmentsInitial()) {
    on<FetchAppointmentsBlocEvent>((event, emit) async {
      emit(FetchAppointmentsLoading());

      final result = await getAppointmentUseCase(event.params);

      result.fold((l) => emit(FetchAppointmentsFailure(l.errorMessage)), (r) {
        return emit(FetchAppointmentsSuccess(r, event.params));
      });
    });

    on<FetchNextAppointmentsEvent>((event, emit) async {
      FetchAppointmentsSuccess loadedState = state as FetchAppointmentsSuccess;
      loadedState.params.pageNumber = loadedState.params.pageNumber! + 1;

      final result = await getAppointmentUseCase(loadedState.params);
      final appointmentsList =
          result.fold((l) => <AppointmentModel>[], (r) => r);

      emit(loadedState
          .copyWith(events: [...loadedState.events, ...appointmentsList]));
    }, transformer: throttleDroppablePost(const Duration(seconds: 1)));
  }
}
