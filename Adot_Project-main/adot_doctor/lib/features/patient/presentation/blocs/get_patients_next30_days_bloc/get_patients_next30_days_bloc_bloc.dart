import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_next30_days_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_patients_next30_days_bloc_event.dart';
part 'get_patients_next30_days_bloc_state.dart';

class GetPatientsNext30DaysBlocBloc extends Bloc<GetPatientsNext30DaysBlocEvent,
    GetPatientsNext30DaysBlocState> {
  GetPatientsNext30DaysUseCase getPatientsNext30DaysUseCase;
  GetPatientsNext30DaysBlocBloc(this.getPatientsNext30DaysUseCase)
      : super(GetPatientsNext30DaysBlocInitial()) {
    on<GetPatientsNext30DaysEvent>((event, emit) async {
      emit(GetPatientsNext30DaysBlocLoading());

      final result = await getPatientsNext30DaysUseCase(event.params);

      result.fold((l) => emit(GetPatientsNext30DaysBlocError(l.errorMessage)),
          (r) => emit(GetPatientsNext30DaysBlocLoaded(r)));
    });
  }
}
