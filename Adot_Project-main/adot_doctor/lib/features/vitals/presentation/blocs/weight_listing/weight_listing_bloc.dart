import 'dart:async';

import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_weight.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'weight_listing_event.dart';
part 'weight_listing_state.dart';

class WeightListingBloc extends Bloc<WeightListingEvent, WeightListingState> {
  final GetWeightListusecase getWeightListusecase;

  WeightListingBloc({required this.getWeightListusecase})
      : super(WeightListingInitial()) {
    on<GetWeightListingEvent>(weightListingEventImplemented);
  }

  FutureOr<void> weightListingEventImplemented(
      GetWeightListingEvent event, Emitter<WeightListingState> emit) async {
    emit(WeightListingLoadingState());
    final result = await getWeightListusecase
        .call(WeightParam(patientId: event.patientId));
    result.fold(
        (l) => emit(WeightListingErrorState(errorMessage: l.errorMessage)),
        (r) => emit(WeightListingSuccessState(weightList: r)));
  }
}
