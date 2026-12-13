import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_sugar_level_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_all_sugar_level_list_event.dart';
part 'get_all_sugar_level_list_state.dart';

class GetAllSugarLevelListBloc
    extends Bloc<GetAllSugarLevelListEvent, GetAllSugarLevelListState> {
  final GetSugarLevelUsecase getSugarLevelUsecase;
  GetAllSugarLevelListBloc(this.getSugarLevelUsecase)
      : super(GetAllSugarLevelListInitial()) {
    on<GetAllSugarLevelListEventImp>(getAllSugarLevelListEventImp);
    on<GetAllSugarLevelListEventOther>(getAllSugarLevelListEventOther);
  }

  FutureOr<void> getAllSugarLevelListEventImp(
      GetAllSugarLevelListEventImp event,
      Emitter<GetAllSugarLevelListState> emit) async {
    emit(GetAllSugarLevelListLoadingState());
    final result = await getSugarLevelUsecase(GetSugarLevelParam());
    result.fold((l) => emit(GetAllSugarLevelListErrorState()),
        (r) => emit(GetAllSugarLevelListSuccessState(slList: r)));
  }

  Future<FutureOr<void>> getAllSugarLevelListEventOther(
      GetAllSugarLevelListEventOther event,
      Emitter<GetAllSugarLevelListState> emit) async {
    final result = await getSugarLevelUsecase(GetSugarLevelParam());
    result.fold((l) => emit(GetAllSugarLevelListErrorState()),
        (r) => emit(GetAllSugarLevelListSuccessState(slList: r)));
  }
}
