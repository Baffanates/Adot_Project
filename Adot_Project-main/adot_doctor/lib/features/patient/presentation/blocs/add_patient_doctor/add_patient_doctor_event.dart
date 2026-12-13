part of 'add_patient_doctor_bloc.dart';

@immutable
sealed class AddPatientDoctorEvent {}

class AddPatientDoctorEventInit extends AddPatientDoctorEvent {
  final String patientId;
  AddPatientDoctorEventInit({required this.patientId});
}
