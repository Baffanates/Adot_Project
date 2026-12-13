import 'package:adot_doctor/features/patient/domain/usecases/addPatientDoctorUsecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_patient_doctor_event.dart';
part 'add_patient_doctor_state.dart';

class AddPatientDoctorBloc
    extends Bloc<AddPatientDoctorEvent, AddPatientDoctorState> {
  AddPatientDoctorUsecase addPatientDoctorUsecase;
  AddPatientDoctorBloc(this.addPatientDoctorUsecase)
      : super(AddPatientDoctorInitial()) {
    on<AddPatientDoctorEventInit>(addPatientDoctorHandler);
  }
  void addPatientDoctorHandler(AddPatientDoctorEventInit event,
      Emitter<AddPatientDoctorState> emit) async {
    emit(AddPatientDoctorLoading());
    final result = await addPatientDoctorUsecase
        .call(AddpatientdoctorParams(patientId: event.patientId));
    result.fold((l) => emit(AddPatientDoctorFailure(l.errorMessage)),
        (r) => emit(AddPatientDoctorSuccess()));
  }
}
