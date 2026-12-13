part of 'get_doctor_profile_bloc.dart';

@immutable
sealed class GetDoctorProfileState {}

final class GetDoctorProfileInitial extends GetDoctorProfileState {}

final class GetDoctorProfileLoading extends GetDoctorProfileState {}

final class GetDoctorProfileLoaded extends GetDoctorProfileState {
  final DoctorEntity doctor;

  GetDoctorProfileLoaded(this.doctor);
}

final class GetDoctorProfileError extends GetDoctorProfileState {
  final String message;

  GetDoctorProfileError(this.message);
}
