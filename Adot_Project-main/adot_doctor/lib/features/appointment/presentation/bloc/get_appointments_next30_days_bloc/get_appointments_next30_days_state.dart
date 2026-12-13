part of 'get_appointments_next30_days_bloc.dart';

@immutable
sealed class GetAppointmentsNext30DaysState {}

final class GetAppointmentsNext30DaysInitial extends GetAppointmentsNext30DaysState {}

final class GetAppointmentsNext30DaysLoading extends GetAppointmentsNext30DaysState {}

final class GetAppointmentsNext30DaysLoaded extends GetAppointmentsNext30DaysState {
  AllAppointmentEntity appointmentEntity;
  GetAppointmentsNext30DaysLoaded(this.appointmentEntity);
}

final class GetAppointmentsNext30DaysFailed extends GetAppointmentsNext30DaysState {
  String errorMessage;
  GetAppointmentsNext30DaysFailed(this.errorMessage);
}