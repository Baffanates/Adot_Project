import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patient_notes_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_patient_note_event.dart';
part 'get_patient_note_state.dart';

class GetPatientNoteBloc
    extends Bloc<GetPatientNoteEvent, GetPatientNoteState> {
  GetPatientNotesUsecase getPatientNoteUsecase;
  GetPatientNoteBloc(this.getPatientNoteUsecase)
      : super(GetPatientNoteInitial()) {
    on<GetPatientNoteEventImplemented>(getPatientNoteHandler);
  }

  void getPatientNoteHandler(
    GetPatientNoteEventImplemented event,
    Emitter<GetPatientNoteState> emit,
  ) async {
    emit(GetPatientNoteLoading());
    final result = await getPatientNoteUsecase
        .call(GetPatientNotesParam(patientId: event.patientId));
    result.fold((l) => emit(GetPatientNoteError(l.errorMessage)),
        (r) => emit(GetPatientNoteSuccess(r)));
  }
}
