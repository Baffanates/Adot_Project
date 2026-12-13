part of 'get_patients_next30_days_bloc_bloc.dart';

@immutable
sealed class GetPatientsNext30DaysBlocState {}

final class GetPatientsNext30DaysBlocInitial extends GetPatientsNext30DaysBlocState {}

final class GetPatientsNext30DaysBlocLoading extends GetPatientsNext30DaysBlocState {}

final class GetPatientsNext30DaysBlocLoaded extends GetPatientsNext30DaysBlocState {
  final PatientsListEntity patientsListEntity;

  GetPatientsNext30DaysBlocLoaded(this.patientsListEntity);
}

final class GetPatientsNext30DaysBlocError extends GetPatientsNext30DaysBlocState {
  final String errorMessage;

  GetPatientsNext30DaysBlocError(this.errorMessage);
}
