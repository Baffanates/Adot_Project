part of 'edit_patient_info_bloc.dart';

@immutable
sealed class EditPatientInfoEvent {}

class EditPatientInfoEventImplemented extends EditPatientInfoEvent {
  EditPatientInfoParam param;
  EditPatientInfoEventImplemented(this.param);
}
