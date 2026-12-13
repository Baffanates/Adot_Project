import 'dart:async';

import 'package:adot_doctor/features/vitals/domain/entity/sugar_level_entity.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_sugar_level_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'sugar_level_listing_event.dart';
part 'sugar_level_listing_state.dart';

class SugarLevelListingBloc
    extends Bloc<SugarLevelListingEvent, SugarLevelListingState> {
  final GetSugarLevelUsecase getSugarLevelUsecase;
  SugarLevelListingBloc({required this.getSugarLevelUsecase})
      : super(SugarLevelListingInitial()) {
    on<GetSugarLevelListingEvent>(sugarLevelListingEvent);
  }

  FutureOr<void> sugarLevelListingEvent(GetSugarLevelListingEvent event,
      Emitter<SugarLevelListingState> emit) async {
    emit(SugarLevelListingLoadingState());
    final result = await getSugarLevelUsecase
        .call(GetSugarLevelParam(patientId: event.patientId));
    result.fold((l) => emit(SugarLevelListingErrorState(l.errorMessage)),
        (r) => emit(SugarLevelListingSuccessState(r)));
  }
}
