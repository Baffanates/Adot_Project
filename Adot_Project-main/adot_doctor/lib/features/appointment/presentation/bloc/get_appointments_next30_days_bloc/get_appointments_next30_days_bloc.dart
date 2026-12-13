import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/entity/all_appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_next30_days.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_appointments_next30_days_event.dart';
part 'get_appointments_next30_days_state.dart';

class GetAppointmentsNext30DaysBloc extends Bloc<GetAppointmentsNext30DaysEvent, GetAppointmentsNext30DaysState> {
  
  GetAppointmentsNext30DaysUseCase getAppointmentsNext30DaysUseCase;

  GetAppointmentsNext30DaysBloc(this.getAppointmentsNext30DaysUseCase) : super(GetAppointmentsNext30DaysInitial()) {
    on<GetAppointmentsNext30DaysBlocEvent>((event, emit) async {
      emit(GetAppointmentsNext30DaysLoading());

      final result = await getAppointmentsNext30DaysUseCase(NoParams());

      result.fold((l) => emit(GetAppointmentsNext30DaysFailed(l.errorMessage)), (r) {
        return emit(GetAppointmentsNext30DaysLoaded(r));
      });
    });
  }
}
