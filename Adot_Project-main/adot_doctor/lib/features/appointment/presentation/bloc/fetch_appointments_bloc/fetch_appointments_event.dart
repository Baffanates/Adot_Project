part of 'fetch_appointments_bloc.dart';

@immutable
sealed class FetchAppointmentsEvent {}

class FetchAppointmentsBlocEvent extends FetchAppointmentsEvent {
  GetAppointmentParams params;
  FetchAppointmentsBlocEvent(this.params);
}

class FetchNextAppointmentsEvent extends FetchAppointmentsEvent {
  FetchNextAppointmentsEvent();
}
