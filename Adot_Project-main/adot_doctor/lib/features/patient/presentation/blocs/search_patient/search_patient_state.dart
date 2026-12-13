part of 'search_patient_bloc.dart';

@immutable
sealed class SearchPatientState {}

final class SearchPatientInitial extends SearchPatientState {}

final class SearchPatientLoading extends SearchPatientState {}

final class SearchPatientSuccess extends SearchPatientState {
  PatientEntity patientEntity;

  SearchPatientSuccess(this.patientEntity);
}

final class SearchPatientError extends SearchPatientState {
  String errorMessage;
  SearchPatientError(this.errorMessage);
}
