part of 'patient_note_bloc.dart';

@immutable
sealed class PatientNoteEvent {}

class AddPatientNoteEvent extends PatientNoteEvent {
  AddPatientNoteParam addParam;
  AddPatientNoteEvent({required this.addParam});
}

class EditPatientNoteEvent extends PatientNoteEvent {
  EditPatientNoteParam editParam;
  EditPatientNoteEvent({required this.editParam});
}

class DeletePatientNoteEvent extends PatientNoteEvent {
  String noteId;
  DeletePatientNoteEvent({required this.noteId});
}
