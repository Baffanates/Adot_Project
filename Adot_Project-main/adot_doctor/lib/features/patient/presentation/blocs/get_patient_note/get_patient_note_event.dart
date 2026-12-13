part of 'get_patient_note_bloc.dart';

@immutable
sealed class GetPatientNoteEvent {}

class GetPatientNoteEventImplemented extends GetPatientNoteEvent {
  String patientId;
  GetPatientNoteEventImplemented({required this.patientId});
}
