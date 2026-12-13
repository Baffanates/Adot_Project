import 'dart:async';

import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_medication_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'medication_bloc_event.dart';
part 'medication_bloc_state.dart';

class MedicationBloc extends Bloc<MedicationBlocEvent, MedicationBlocState> {
  AddMedicationUsecase addMedicationUsecase;
  EditMedicationUsecase editMedicationUsecase;
  DeleteMedicationUsecase deleteMedicationUsecase;

  MedicationBloc(this.addMedicationUsecase, this.editMedicationUsecase,
      this.deleteMedicationUsecase)
      : super(MedicationBlocInitial()) {
    on<AddMedicationBlocEvent>(addMedicationEvent);
    on<EditMedicationBlocEvent>(editMedicationEvent);
    on<DeleteMedicationBlocEvent>(deleteMedicationEvent);
  }

  FutureOr<void> addMedicationEvent(
      AddMedicationBlocEvent event, Emitter<MedicationBlocState> emit) async {
    emit(MedicationBlocLoading());

    final result = await addMedicationUsecase.call(event.params);
    print(result);
    result.fold((l) => emit(MedicationBlocError(l)),
        (r) => emit(MedicationBlocSuccess()));
  }

  FutureOr<void> editMedicationEvent(
      EditMedicationBlocEvent event, Emitter<MedicationBlocState> emit) async {
    emit(MedicationBlocLoading());

    final result = await editMedicationUsecase.call(event.params);
    print(result);
    result.fold((l) => emit(MedicationBlocError(l)),
        (r) => emit(MedicationBlocSuccess()));
  }

  FutureOr<void> deleteMedicationEvent(DeleteMedicationBlocEvent event,
      Emitter<MedicationBlocState> emit) async {
    emit(MedicationBlocLoading());

    final result = await deleteMedicationUsecase.call(event.params);
    print(result);
    result.fold((l) => emit(MedicationBlocError(l)),
        (r) => emit(MedicationBlocSuccess()));
  }
}
