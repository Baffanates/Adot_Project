part of 'patient_note_bloc.dart';

@immutable
sealed class PatientNoteState {}

final class PatientNoteInitial extends PatientNoteState {}

final class PatientNoteSuccess extends PatientNoteState {}

final class PatientNoteError extends PatientNoteState {
  final String errorMessage;

  PatientNoteError(this.errorMessage);
}

final class PatientNoteLoading extends PatientNoteState {}
