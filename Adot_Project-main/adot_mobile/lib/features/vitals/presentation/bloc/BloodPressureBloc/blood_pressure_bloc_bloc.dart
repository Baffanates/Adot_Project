import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/usecases/add_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_blood_pressure_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'blood_pressure_bloc_event.dart';
part 'blood_pressure_bloc_state.dart';

class BloodPressureBlocBloc
    extends Bloc<BloodPressureBlocEvent, BloodPressureBlocState> {
  AddBloodPressureUsecase addBloodPressureUsecase;
  EditBloodPressureUsecase editBloodPressureUsecase;
  DeleteBloodPressureUsecase deleteBloodPressureUsecase;
  BloodPressureBlocBloc(
      {required this.addBloodPressureUsecase,
      required this.deleteBloodPressureUsecase,
      required this.editBloodPressureUsecase})
      : super(BloodPressureBlocInitial()) {
    on<AddBloodPressureEvent>(addBloodPressureEvent);

    on<DeleteBloodPressureEvent>(deleteBloodPressureEvent);
    on<EditBloodPressureEvent>(editBloodPressureEvent);
  }

  FutureOr<void> addBloodPressureEvent(
      AddBloodPressureEvent event, Emitter<BloodPressureBlocState> emit) async {
    emit(AddBloodPressureLoadingState());
    final result = await addBloodPressureUsecase(AddBloodPressureParam(
        unit: event.unit,
        createdAt: event.createdAt,
        diastolic: event.diastolic,
        systolic: event.systolic));
    result.fold((l) => emit(AddBloodPressureFailedState()),
        (r) => emit(AddBloodPressureSuccessState()));
  }

  FutureOr<void> deleteBloodPressureEvent(DeleteBloodPressureEvent event,
      Emitter<BloodPressureBlocState> emit) async {
    emit(DeleteBloodPressureLoadingState());
    final result =
        await deleteBloodPressureUsecase(DeleteBloodPressureParam(event.bpId));
    result.fold((l) => emit(DeleteBloodPressureFailedState()),
        (r) => emit(DeleteBloodPressureSuccessState()));
  }

  FutureOr<void> editBloodPressureEvent(EditBloodPressureEvent event,
      Emitter<BloodPressureBlocState> emit) async {
    emit(EditBloodPressureLoadingState());
    final result = await editBloodPressureUsecase(
      EditBloodPresureParam(
          id: event.id,
          unit: event.unit,
          createdAt: event.createdAt,
          updatedAt: event.updatedAt,
          diastolic: event.diastolic,
          systolic: event.systolic),
    );
    result.fold((l) => emit(EditBloodPressureFailedState()),
        (r) => emit(EditBloodPressureSuccessState()));
  }
}
