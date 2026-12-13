part of 'get_patients_homepage_bloc.dart';

@immutable
sealed class GetPatientsHomePageEvent {}

class GetPatientsHomePageBlocEvent extends GetPatientsHomePageEvent {
  GetPatientsParam param;
  GetPatientsHomePageBlocEvent(this.param);
}
