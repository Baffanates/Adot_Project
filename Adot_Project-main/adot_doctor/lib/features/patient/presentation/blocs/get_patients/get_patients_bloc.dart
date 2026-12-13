import 'package:adot_doctor/features/patient/data/model/Patient_model.dart';
import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:meta/meta.dart';

part 'get_patients_event.dart';
part 'get_patients_state.dart';


EventTransformer<E> throttleDroppablePost<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class GetPatientsBloc extends Bloc<GetPatientsEvent, GetPatientsState> {
  GetPatientsUseCase getPatientsUsecase;
  GetPatientsBloc(this.getPatientsUsecase) : super(GetPatientsInitial()) {
    on<GetPatientsBlocEvent>(_getPatients);
    on<LoadMorePatients>(_getPatientsPagination, transformer: throttleDroppablePost(const Duration(seconds: 1)));
  }

  Future<void> _getPatients(
      GetPatientsBlocEvent event, Emitter<GetPatientsState> emit) async {
    emit(GetPatientsLoading());
    final result = await getPatientsUsecase(event.param);
    result.fold((l) => emit(GetPatientsFailed(l.errorMessage)),
        (r) => emit(GetPatientsLoaded(r, event.param)));
  }

  Future<void> _getPatientsPagination(
      LoadMorePatients event, Emitter<GetPatientsState> emit) async {
    GetPatientsLoaded loadedState = state as GetPatientsLoaded;
    loadedState.param.pageNumber += 1;

    final result = await getPatientsUsecase(loadedState.param);
    final patientsList =
        result.fold((l) => <PatientModel>[], (r) => r.patients);
    for (var patient in patientsList) {
      loadedState.patientsListEntity.patients.add(patient);
    }
    emit(GetPatientsLoading());
    emit(loadedState);
  }
}
