part of 'get_patient_note_bloc.dart';

@immutable
sealed class GetPatientNoteState {}

final class GetPatientNoteInitial extends GetPatientNoteState {}

final class GetPatientNoteLoading extends GetPatientNoteState {}

final class GetPatientNoteSuccess extends GetPatientNoteState {
  List<PatientNoteEntity> patientNoteList;

  GetPatientNoteSuccess(this.patientNoteList);
}

final class GetPatientNoteError extends GetPatientNoteState {
  String errorMessage;

  GetPatientNoteError(this.errorMessage);
}
