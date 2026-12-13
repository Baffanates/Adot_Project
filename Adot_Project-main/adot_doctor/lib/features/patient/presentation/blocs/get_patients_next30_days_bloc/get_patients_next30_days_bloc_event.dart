part of 'get_patients_next30_days_bloc_bloc.dart';

@immutable
sealed class GetPatientsNext30DaysBlocEvent {}

final class GetPatientsNext30DaysEvent extends GetPatientsNext30DaysBlocEvent {
  final GetPatientsParam params;

  GetPatientsNext30DaysEvent(this.params);
}