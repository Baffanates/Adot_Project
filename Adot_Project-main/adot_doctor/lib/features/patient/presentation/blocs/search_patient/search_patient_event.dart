part of 'search_patient_bloc.dart';

@immutable
sealed class SearchPatientEvent {}

class GetSearchedPatientEvent extends SearchPatientEvent {
  String phoneNumber;
  GetSearchedPatientEvent({required this.phoneNumber});
}
