part of 'search_hospital_bloc.dart';

@immutable
sealed class SearchHospitalState {}

final class SearchHospitalInitial extends SearchHospitalState {}

final class SearchHospitalLoading extends SearchHospitalState {}

final class SearchHospitalSuccess extends SearchHospitalState {
  final List<HospitalEntity> hospitals;

  SearchHospitalSuccess(this.hospitals);
}

final class SearchHospitalFailure extends SearchHospitalState {
  final String errorMessage;

  SearchHospitalFailure(this.errorMessage);
}
