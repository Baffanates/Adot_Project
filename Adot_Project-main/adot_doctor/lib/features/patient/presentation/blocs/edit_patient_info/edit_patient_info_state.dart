part of 'edit_patient_info_bloc.dart';

@immutable
sealed class EditPatientInfoState {}

final class EditPatientInfoInitial extends EditPatientInfoState {}

final class EditPatientInfoLoading extends EditPatientInfoState {}

final class EditPatientInfoSuccess extends EditPatientInfoState {
  final EditPatientInfoParam editPatientInfoParam;

  EditPatientInfoSuccess(this.editPatientInfoParam);
}

final class EditPatientInfoError extends EditPatientInfoState {
  final String errorMessage;

  EditPatientInfoError(this.errorMessage);
}
