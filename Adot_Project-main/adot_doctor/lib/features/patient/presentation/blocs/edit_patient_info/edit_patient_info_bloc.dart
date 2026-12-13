import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'edit_patient_info_event.dart';
part 'edit_patient_info_state.dart';

class EditPatientInfoBloc
    extends Bloc<EditPatientInfoEvent, EditPatientInfoState> {
  EditPatientInfoUsecase editPatientInfoUsecase;
  EditPatientInfoBloc(this.editPatientInfoUsecase)
      : super(EditPatientInfoInitial()) {
    on<EditPatientInfoEventImplemented>(editPatientInfoHandler);
  }
  Future<void> editPatientInfoHandler(EditPatientInfoEventImplemented event,
      Emitter<EditPatientInfoState> emit) async {
    emit(EditPatientInfoLoading());
    final result = await editPatientInfoUsecase.call(event.param);
    result.fold((l) => emit(EditPatientInfoError(l.errorMessage)),
        (r) => emit(EditPatientInfoSuccess(r)));
  }
}
