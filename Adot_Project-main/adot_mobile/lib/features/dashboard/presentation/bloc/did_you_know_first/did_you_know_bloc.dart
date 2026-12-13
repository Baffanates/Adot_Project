import 'dart:async';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_by_day_usecase.dart';

import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'did_you_know_event.dart';
part 'did_you_know_state.dart';

class DidYouKnowBloc extends Bloc<DidYouKnowEvent, DidYouKnowState> {
  GetDidYouKnowUsecase getDidYouKnowUsecase;
  GetDidYouKnowByDayUsecase getDidYouKnowByDayUsecase;

  DidYouKnowBloc(
      {required this.getDidYouKnowUsecase,
      required this.getDidYouKnowByDayUsecase})
      : super(DidYouKnowInitial()) {
    on<DidYouKnowEventLoad>(didYouKnowEventLoadHandler);
  }

  FutureOr<void> didYouKnowEventLoadHandler(
      DidYouKnowEventLoad event, Emitter<DidYouKnowState> emit) async {
    emit(DidYouKnowLoading());
    final response = await getDidYouKnowUsecase(DidYouKnowParam());
    response.fold((l) {
      emit(DidYouKnowErrorState(l.errorMessage));
    }, (r) {
      emit(DidYouKnowSuccessState(r));
    });
  }
}
