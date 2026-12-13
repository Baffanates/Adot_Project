import 'dart:async';

import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_weight_graph_element.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'weight_graph_listing_event.dart';
part 'weight_graph_listing_state.dart';

class WeightGraphListingBloc
    extends Bloc<WeightGraphListingEvent, WeightGraphListingState> {
  final GetWeightGraphElementUsecase getWeightGraphElement;
  WeightGraphListingBloc({required this.getWeightGraphElement})
      : super(WeightGraphListingInitial()) {
    on<GetWeightGraphListingEvent>(getWeightListingEvent);
  }

  FutureOr<void> getWeightListingEvent(GetWeightGraphListingEvent event,
      Emitter<WeightGraphListingState> emit) async {
    emit(WeightGraphListingLoadingState());
    final result = await getWeightGraphElement.call(GetWeightGraphParam(
        month: event.month, year: event.year, patientId: event.patientId));
    result.fold(
        (l) => emit(WeightGraphListingErrorState(errorMessage: l.errorMessage)),
        (r) => emit(WeightGraphListingSuccessState(r)));
  }
}
