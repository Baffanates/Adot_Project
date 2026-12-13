import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patient_info_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'patient_info_event.dart';
part 'patient_info_state.dart';

class PatientInfoBloc extends Bloc<PatientInfoEvent, PatientInfoState> {
  GetPatientInfoUsecase getPatientInfoUsecase;

  PatientInfoBloc(this.getPatientInfoUsecase) : super(PatientInfoInitial()) {
    on<GetPatientInfoEvent>(getPatientInfoEvent);
  }

  Future<void> getPatientInfoEvent(
      GetPatientInfoEvent event, Emitter<PatientInfoState> emit) async {
    emit(PatientInfoLoading());
    final result = await getPatientInfoUsecase
        .call(GetPatientParam(patientId: event.patientId));
    result.fold((l) => emit(PatientInfoError(l.errorMessage)),
        (r) => emit(PatientInfoSuccess(r)));
  }
}
