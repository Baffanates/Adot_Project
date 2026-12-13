import 'dart:async';

import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/edit_medication_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'medication_bloc_event.dart';
part 'medication_bloc_state.dart';

class MedicationBloc extends Bloc<MedicationBlocEvent, MedicationBlocState> {
  AddMedicationUsecase addMedicationUsecase;
  EditMedicationUsecase editMedicationUsecase;

  MedicationBloc(
    this.addMedicationUsecase,
    this.editMedicationUsecase,
  ) : super(MedicationBlocInitial()) {
    on<AddMedicationBlocEvent>(addMedicationEvent);
    on<EditMedicationBlocEvent>(editMedicationEvent);
  }

  FutureOr<void> addMedicationEvent(
      AddMedicationBlocEvent event, Emitter<MedicationBlocState> emit) async {
    emit(MedicationBlocLoading());

    final result = await addMedicationUsecase.call(event.params);
    result.fold((l) => emit(MedicationBlocError(l)),
        (r) => emit(MedicationBlocSuccess()));
  }

  FutureOr<void> editMedicationEvent(
      EditMedicationBlocEvent event, Emitter<MedicationBlocState> emit) async {
    emit(MedicationBlocLoading());

    final result = await editMedicationUsecase.call(event.params);
    result.fold((l) => emit(MedicationBlocError(l)),
        (r) => emit(MedicationBlocSuccess()));
  }
}
