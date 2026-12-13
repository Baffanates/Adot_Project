import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'fetch_upcoming_bloc_event.dart';
part 'fetch_upcoming_bloc_state.dart';

class FetchUpcomingBlocBloc
    extends Bloc<FetchUpcomingBlocEvent, FetchUpcomingBlocState> {
  GetUpcomingAppointmentUseCase getAppointmentUseCase;
  FetchUpcomingBlocBloc(this.getAppointmentUseCase)
      : super(FetchUpcomingBlocInitial()) {
    on<FetchUpcomingBloc>((event, emit) async {
      emit(FetchUpcomingBlocLoading());

      final result = await getAppointmentUseCase(event.params);

      result.fold((l) => emit(FetchUpcomingBlocFailure()), (r) {
        return emit(FetchUpcomingBlocSuccess(r));
      });
    });
  }
}
