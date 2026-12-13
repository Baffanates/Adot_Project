part of 'get_doctors_bloc_bloc.dart';

@immutable
sealed class GetDoctorsBlocState {}

final class GetDoctorsBlocInitial extends GetDoctorsBlocState {}

final class GetDoctorsBlocLoading extends GetDoctorsBlocState {}

final class GetDoctorsBlocLoaded extends GetDoctorsBlocState {
  final List<DoctorEntity> doctors;

  GetDoctorsBlocLoaded(this.doctors);
}

final class GetDoctorsBlocError extends GetDoctorsBlocState {
  final String message;

  GetDoctorsBlocError(this.message);
}
