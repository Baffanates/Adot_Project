import 'dart:async';

import 'package:adot_doctor/features/patient/domain/usecases/addPateientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/delete_patient_note_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/editPatientNoteUsecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'patient_note_event.dart';
part 'patient_note_state.dart';

class PatientNoteBloc extends Bloc<PatientNoteEvent, PatientNoteState> {
  final AddPatientNoteUsecase addPatientNoteUsecase;
  final EditPatientNoteUsecase editPatientNoteUsecase;
  final DeletePatientNoteUsecase deletePatientNoteUsecase;
  PatientNoteBloc(
      {required this.addPatientNoteUsecase,
      required this.editPatientNoteUsecase,
      required this.deletePatientNoteUsecase})
      : super(PatientNoteInitial()) {
    on<AddPatientNoteEvent>(addPatientNoteHandler);
    on<EditPatientNoteEvent>(editPatientNoteHandler);
    on<DeletePatientNoteEvent>(deletePatientNoteHandler);
  }
  void addPatientNoteHandler(
      AddPatientNoteEvent event, Emitter<PatientNoteState> emit) async {
    emit(PatientNoteLoading());
    final result = await addPatientNoteUsecase.call(event.addParam);
    result.fold((l) => emit(PatientNoteError(l.errorMessage)),
        (r) => emit(PatientNoteSuccess()));
  }

  void editPatientNoteHandler(
      EditPatientNoteEvent event, Emitter<PatientNoteState> emit) async {
    emit(PatientNoteLoading());
    final result = await editPatientNoteUsecase.call(event.editParam);
    result.fold((l) => emit(PatientNoteError(l.errorMessage)),
        (r) => emit(PatientNoteSuccess()));
  }

  void deletePatientNoteHandler(
      DeletePatientNoteEvent event, Emitter<PatientNoteState> emit) async {
    emit(PatientNoteLoading());
    final result = await deletePatientNoteUsecase
        .call(DeletePatientNoteParam(noteId: event.noteId));
    result.fold((l) => emit(PatientNoteError(l.errorMessage)),
        (r) => emit(PatientNoteSuccess()));
  }
}
