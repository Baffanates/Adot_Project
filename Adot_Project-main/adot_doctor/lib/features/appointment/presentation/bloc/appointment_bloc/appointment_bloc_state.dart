part of 'appointment_bloc.dart';

@immutable
sealed class AppointmentBlocState {}

final class AppointmentBlocInitial extends AppointmentBlocState {}

final class AppointmentBlocLoading extends AppointmentBlocState {}

final class AppointmentBlocSuccess extends AppointmentBlocState {}

final class AppointmentBlocError extends AppointmentBlocState {
  final Failure failure;

  AppointmentBlocError(this.failure);
}
