import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_sugar_graph_element.dart';

import 'package:adot_mobile/features/vitals/domain/usecases/get_weight_graph_element.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_graph_element_event.dart';
part 'get_graph_element_state.dart';

class GetGraphElementBloc
    extends Bloc<GetGraphElementEvent, GetGraphElementState> {
  final GetWeightGraphElement weightGraph;
  final GetSugarGraphElementUsecase sugarGraph;
  GetGraphElementBloc({required this.weightGraph, required this.sugarGraph})
      : super(GetGraphElementInitial()) {
    on<GetWeightGraphElementEvent>(getGraphElementEventImp);
    on<GetSugarGraphElementEvent>(getSugarGraphElementEvent);
  }

  FutureOr<void> getGraphElementEventImp(GetWeightGraphElementEvent event,
      Emitter<GetGraphElementState> emit) async {
    emit(GetGraphElementLoadingState());
    final result = await weightGraph(
        GetWeightGraphParam(month: event.month, year: event.year));
    result.fold((l) => emit(GetGraphElementLoadingState()),
        (r) => emit(GetGraphElementSuccessState(graphList: r)));
  }

  FutureOr<void> getSugarGraphElementEvent(GetSugarGraphElementEvent event,
      Emitter<GetGraphElementState> emit) async {
    emit(GetGraphElementLoadingState());
    final result = await sugarGraph(
        GetSugarElementParam(month: event.month, year: event.year));
    result.fold((l) => emit(GetGraphElementLoadingState()),
        (r) => emit(GetGraphElementSuccessState(graphList: r)));
  }
}
