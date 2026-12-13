part of 'get_patients_bloc.dart';

@immutable
sealed class GetPatientsEvent {}

class GetPatientsBlocEvent extends GetPatientsEvent {
  GetPatientsParam param;
  GetPatientsBlocEvent(this.param);
}

class LoadMorePatients extends GetPatientsEvent {
  
  LoadMorePatients();
}
