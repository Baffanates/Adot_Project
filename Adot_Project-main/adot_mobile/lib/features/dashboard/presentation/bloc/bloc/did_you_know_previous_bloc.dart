import 'dart:async';

import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_by_day_usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'did_you_know_previous_event.dart';
part 'did_you_know_previous_state.dart';

class DidYouKnowPreviousBloc
    extends Bloc<DidYouKnowPreviousEvent, DidYouKnowPreviousState> {
  GetDidYouKnowByDayUsecase getDidYouKnowByDayUsecase;
  GetDidYouKnowUsecase getDidYouKnowUsecase;
  DidYouKnowPreviousBloc(
      {required this.getDidYouKnowUsecase,
      required this.getDidYouKnowByDayUsecase})
      : super(DidYouKnowPreviousInitial()) {
    on<DidYouKnowEventByDay>(didYouKnowEventByDay);
    on<DidYouKnowEventByCurrentDay>(didYouKnowEventLoadHandler);
  }
  FutureOr<void> didYouKnowEventByDay(
      DidYouKnowEventByDay event, Emitter<DidYouKnowPreviousState> emit) async {
    emit(DidYouKnowPreviousLoading());
    final response =
        await getDidYouKnowByDayUsecase(DidYouKnowByDayParam(event.day));
    response.fold((l) {
      (DidYouKnowPreviousErrorState(l.errorMessage));
    }, (r) {
      emit(DidYouKnowPreviousSuccessState(r));
    });
  }

  FutureOr<void> didYouKnowEventLoadHandler(DidYouKnowEventByCurrentDay event,
      Emitter<DidYouKnowPreviousState> emit) async {
    emit(DidYouKnowPreviousLoading());
    final response = await getDidYouKnowUsecase(DidYouKnowParam());
    response.fold((l) {
      emit(DidYouKnowPreviousErrorState(l.errorMessage));
    }, (r) {
      emit(DidYouKnowPreviousSuccessState(r));
    });
  }
}
