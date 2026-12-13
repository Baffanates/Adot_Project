import 'dart:async';

import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'feedback_event.dart';
part 'feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  final AddFeedbackUsecase addFeedbackUsecase;

  FeedbackBloc(this.addFeedbackUsecase) : super(FeedbackInitial()) {
    on<AddFeedbackEvent>(addFeedbackEventHandler);
  }

  FutureOr<void> addFeedbackEventHandler(
      AddFeedbackEvent event, Emitter<FeedbackState> emit) async {
    emit(FeedbackLoading());
    final response = await addFeedbackUsecase(event.feedback);
    response.fold((l) => emit(FeedbackError()), (r) => emit(FeedbackSuccess()));
  }
}
