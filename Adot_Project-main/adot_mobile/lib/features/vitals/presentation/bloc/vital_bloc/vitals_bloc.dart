import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/usecases/add_weight_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_weight_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_weight_useCase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'vitals_event.dart';
part 'vitals_state.dart';

class VitalsBloc extends Bloc<VitalsEvent, VitalsState> {
  AddWeightusecase addWeightUsecase;
  EditWeightUsecase editWeightUsecase;
  DeleteWeightUsecase deleteWeightUsecase;

  VitalsBloc(
      {required this.addWeightUsecase,
      required this.deleteWeightUsecase,
      required this.editWeightUsecase})
      : super(VitalsInitial()) {
    on<AddWeightEvent>(addWeightEvent);
    on<EditWeightEvent>(editWeightEvent);
    on<DeleteWeightEvent>(deleteWeightEvent);
  }

  FutureOr<void> addWeightEvent(
      AddWeightEvent event, Emitter<VitalsState> emit) async {
    emit(AddWeightLoadingState());
    final result = await addWeightUsecase(AddWeightParam(
        unit: event.unit, createdAt: event.createdAt, value: event.value));
    // print(result);
    result.fold((l) => emit(AddWeightFailedState()),
        (r) => emit(AddWeightSuccessState()));
  }

  FutureOr<void> editWeightEvent(
      EditWeightEvent event, Emitter<VitalsState> emit) async {
    emit(EditWeightLoadingState());
    final result = await editWeightUsecase(EditWeightParam(
        id: event.id,
        unit: event.unit,
        updatedAt: event.updatedAt,
        createdAt: event.createdAt,
        value: event.value));
    // print(result);
    result.fold((l) => emit(EditWeightFailedState()),
        (r) => emit(EditWeightSuccessState()));
  }

  FutureOr<void> deleteWeightEvent(
      DeleteWeightEvent event, Emitter<VitalsState> emit) async {
    emit(DeleteWeightLoadingState());
    final result = await deleteWeightUsecase(DeleteWeightParam(event.id));
    result.fold((l) => emit(DeleteWeightFailedState()),
        (r) => emit(DeleteWeightSuccessState()));
  }
}
