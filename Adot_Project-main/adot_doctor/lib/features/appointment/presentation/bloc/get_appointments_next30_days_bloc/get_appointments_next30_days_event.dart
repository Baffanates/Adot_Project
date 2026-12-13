part of 'get_appointments_next30_days_bloc.dart';

@immutable
sealed class GetAppointmentsNext30DaysEvent {}

class GetAppointmentsNext30DaysBlocEvent extends GetAppointmentsNext30DaysEvent {
  GetAppointmentsNext30DaysBlocEvent();
}
