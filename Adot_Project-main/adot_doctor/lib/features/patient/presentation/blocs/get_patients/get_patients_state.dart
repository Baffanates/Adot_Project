part of 'get_patients_bloc.dart';

@immutable
sealed class GetPatientsState extends Equatable {}

final class GetPatientsInitial extends GetPatientsState {
  @override
  List<Object?> get props => [];
}

final class GetPatientsLoaded extends GetPatientsState {
  PatientsListEntity patientsListEntity;
  GetPatientsParam param;
  GetPatientsLoaded(this.patientsListEntity, this.param);

  @override
  List<Object?> get props => [patientsListEntity.patients.length];
}

final class GetPatientsLoading extends GetPatientsState {
  @override
  List<Object?> get props => [];
}

final class GetPatientsFailed extends GetPatientsState {
  final String errorMessage;
  GetPatientsFailed(this.errorMessage);

  @override
  List<Object?> get props => [];
}
