part of 'get_patients_homepage_bloc.dart';

@immutable
sealed class GetPatientsHomePageState {}

final class GetPatientsHomePageInitial extends GetPatientsHomePageState {}
final class GetPatientsHomePageLoaded extends GetPatientsHomePageState {
  PatientsListEntity patientsListEntity;
  GetPatientsHomePageLoaded(this.patientsListEntity);
}
final class GetPatientsHomePageLoading extends GetPatientsHomePageState {}
final class GetPatientsHomePageFailed extends GetPatientsHomePageState {
    final String errorMessage;
GetPatientsHomePageFailed(this.errorMessage);
}
