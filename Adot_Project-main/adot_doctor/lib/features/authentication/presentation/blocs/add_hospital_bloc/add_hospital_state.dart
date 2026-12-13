part of 'add_hospital_bloc.dart';

@immutable
sealed class AddHospitalState {}

final class AddHospitalInitial extends AddHospitalState {}

final class AddHospitalLoading extends AddHospitalState {}

final class AddHospitalSuccess extends AddHospitalState {
  final HospitalEntity hospital;

  AddHospitalSuccess(this.hospital);
}

final class AddHospitalFailure extends AddHospitalState {
  final String errorMessage;

  AddHospitalFailure(this.errorMessage);
}
