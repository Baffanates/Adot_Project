part of 'search_hospital_bloc.dart';

@immutable
sealed class SearchHospitalEvent {}

final class SearchHospitalInitialEvent extends SearchHospitalEvent {
  final SearchHospitalParams params;

  SearchHospitalInitialEvent({
    required this.params,
  });
}
