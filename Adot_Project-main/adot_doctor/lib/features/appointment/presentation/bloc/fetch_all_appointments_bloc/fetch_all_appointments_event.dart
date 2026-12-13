part of 'fetch_all_appointments_bloc.dart';

@immutable
sealed class FetchAllAppointmentsEvent {}

class FetchAllAppointmentsBlocEvent extends FetchAllAppointmentsEvent {
  GetAppointmentParams params;
  FetchAllAppointmentsBlocEvent(this.params);
}
