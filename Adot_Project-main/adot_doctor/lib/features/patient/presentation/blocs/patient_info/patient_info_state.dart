part of 'patient_info_bloc.dart';

@immutable
sealed class PatientInfoState extends Equatable {
  const PatientInfoState();
  @override
  List<Object> get props => [];
}

final class PatientInfoInitial extends PatientInfoState {}

final class PatientInfoLoading extends PatientInfoState {}

final class PatientInfoSuccess extends PatientInfoState {
  final PatientEntity patientEntity;
  PatientInfoSuccess(this.patientEntity);
  @override
  List<Object> get props => [patientEntity];
}

final class PatientInfoError extends PatientInfoState {
  final String errorMessage;
  PatientInfoError(this.errorMessage);
}
