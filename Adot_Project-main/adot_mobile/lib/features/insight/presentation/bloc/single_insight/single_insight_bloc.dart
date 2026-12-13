import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/mark_as_read_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/save_insight_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'single_insight_event.dart';
part 'single_insight_state.dart';

class SingleInsightBloc extends Bloc<SingleInsightEvent, SingleInsightState> {
  GetSingleInsightUseCase getSingleInsightUseCase;
  SaveInsightUsecase saveInsightUsecase;
  MarkAsReadUseCase markAsReadUseCase;
  SingleInsightBloc(this.getSingleInsightUseCase, this.saveInsightUsecase,
      this.markAsReadUseCase)
      : super(SingleInsightInitial()) {
    on<GetSingleInsightEvent>(_getSingleInsight);
    on<SaveSingleInsightEvent>(_saveInsight);
    on<MarkAsReadInsightEvent>(_markAsRead);
  }

  void _getSingleInsight(
      GetSingleInsightEvent event, Emitter<SingleInsightState> emit) async {
    emit(SingleInsightLoading());

    final response = await getSingleInsightUseCase(
      SingleInsightParams(
        insightId: event.insightId,
      ),
    );

    response.fold(
      (l) => emit(SingleInsightLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(SingleInsightLoaded(
        id: r.id,
        category: r.category,
        content: r.content,
        isSaved: r.isSaved!,
        reviewer: r.reviewer!,
        stage: r.stage,
        thumbnailImage: r.thumbnailImage,
        title: r.title,
        topic: r.topic,
        nextInsights: r.nextInsights!,
        isRead: r.isRead!,
      )),
    );
  }

  void _saveInsight(
      SaveSingleInsightEvent event, Emitter<SingleInsightState> emit) async {
    SingleInsightLoaded loaded = state as SingleInsightLoaded;
    emit(loaded.copyWith(isSaved: !loaded.isSaved));

    final response = await saveInsightUsecase(SingleInsightParams(
        insightId: event.insightId,
        insight: loaded.copyWith(isSaved: !loaded.isSaved)));

    response.fold(
        (l) => null,
        (r) => {
              emit(MarkAsSavedSuccessState()),
              emit(loaded.copyWith(isSaved: !loaded.isSaved))
            });
  }

  void _markAsRead(
      MarkAsReadInsightEvent event, Emitter<SingleInsightState> emit) async {
    SingleInsightLoaded loaded = state as SingleInsightLoaded;
    emit(loaded.copyWith(isRead: !loaded.isRead));

    final response = await markAsReadUseCase(
        SingleInsightParams(insightId: event.insightId));

    response.fold(
        (l) => null,
        (r) => {
              emit(MarkAsReadSuccessState()),
              emit(loaded.copyWith(isRead: !loaded.isRead))
            });
  }
}
