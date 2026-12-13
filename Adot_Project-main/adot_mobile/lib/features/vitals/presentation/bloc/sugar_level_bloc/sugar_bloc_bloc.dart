import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/usecases/add_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_sugar_level.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_sugar_level_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'sugar_bloc_event.dart';
part 'sugar_bloc_state.dart';

class SugarBlocBloc extends Bloc<SugarBlocEvent, SugarBlocState> {
  EditSugarLevelUsecase editSugarLevelUsecase;
  DeleteSugarLevelUsecase deleteSugarLevelUsecase;
  AddSugarLevelUsecase addSugarLevelUsecase;
  SugarBlocBloc({
    required this.addSugarLevelUsecase,
    required this.deleteSugarLevelUsecase,
    required this.editSugarLevelUsecase,
  }) : super(SugarBlocInitial()) {
    on<AddSugarLevelEvent>(addSugarLevelEvent);
    on<DeleteSugarLevelEvent>(deleteSugarLevelEvent);
    on<EditSugarLevelEvent>(editSugarLevelEvent);
    ;
  }

  FutureOr<void> addSugarLevelEvent(
      AddSugarLevelEvent event, Emitter<SugarBlocState> emit) async {
    emit(AddSugarLevelLoadingState());
    final result = await addSugarLevelUsecase(AddSugarLevelParam(
        unit: event.unit, value: event.value, createdAt: event.createdAt));
    result.fold((l) => emit(AddSugarLevelFailedState()),
        (r) => emit(AddSugarLevelSuccessState()));
  }

  Future<FutureOr<void>> deleteSugarLevelEvent(
      DeleteSugarLevelEvent event, Emitter<SugarBlocState> emit) async {
    emit(DeleteSugarLevelLoadingState());
    final result =
        await deleteSugarLevelUsecase(DeleteSugarLevelParam(event.id));
    result.fold((l) => emit(DeleteSugarLevelFailedState()),
        (r) => emit(DeleteSugarLevelSuccessState()));
  }

  FutureOr<void> editSugarLevelEvent(
      EditSugarLevelEvent event, Emitter<SugarBlocState> emit) async {
    emit(EditSugarLevelLoadingState());
    final result = await editSugarLevelUsecase(EditSugarLevelParam(
        id: event.id,
        unit: event.unit,
        updatedAt: event.updatedAt,
        createdAt: event.createdAt,
        value: event.value));
    result.fold((l) => emit(EditSugarLevelFailedState()),
        (r) => emit(EditSugarLevelSuccessState()));
  }
}
