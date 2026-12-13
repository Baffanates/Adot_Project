import 'dart:async';

import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_sugar_graph_element.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'sugar_level_graph_event.dart';
part 'sugar_level_graph_state.dart';

class SugarLevelGraphBloc
    extends Bloc<SugarLevelGraphEvent, SugarLevelGraphState> {
  final GetSugarGraphElementUsecase getSugarGraphElementUsecase;

  SugarLevelGraphBloc({required this.getSugarGraphElementUsecase})
      : super(SugarLevelGraphInitial()) {
    on<GetSugarLevelGraphEvent>(getSugarGraphEvent);
  }

  FutureOr<void> getSugarGraphEvent(
      GetSugarLevelGraphEvent event, Emitter<SugarLevelGraphState> emit) async {
    emit(SugarLevelGraphLoadingState());
    final result = await getSugarGraphElementUsecase.call(GetSugarElementParam(
        month: event.month, year: event.year, patientId: event.patientId));

    result.fold(
        (l) => emit(SugarLevelGraphErrorState(errorMessage: l.errorMessage)),
        (r) => emit(SugarLevelGraphSuccessState(graphs: r)));
  }
}
