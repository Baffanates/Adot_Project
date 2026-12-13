part of 'add_patient_doctor_bloc.dart';

@immutable
sealed class AddPatientDoctorState {}

final class AddPatientDoctorInitial extends AddPatientDoctorState {}

final class AddPatientDoctorLoading extends AddPatientDoctorState {}

final class AddPatientDoctorSuccess extends AddPatientDoctorState {}

final class AddPatientDoctorFailure extends AddPatientDoctorState {
  final String error;

  AddPatientDoctorFailure(this.error);
}
