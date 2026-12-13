part of 'patient_info_bloc.dart';

@immutable
sealed class PatientInfoEvent {}

class GetPatientInfoEvent extends PatientInfoEvent {
  final String patientId;

  GetPatientInfoEvent({required this.patientId});
}
