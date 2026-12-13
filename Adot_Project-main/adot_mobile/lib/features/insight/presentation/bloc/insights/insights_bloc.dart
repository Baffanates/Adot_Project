import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'insights_event.dart';
part 'insights_state.dart';

class InsightsBloc extends Bloc<InsightsEvent, InsightsState> {
  GetInsightsByTopicUseCase getInsightsByTopicUseCase;

  InsightsBloc(this.getInsightsByTopicUseCase) : super(InsightsInitial()) {
    on<GetInsightsEvent>(_getInsightsByTopic);
    on<ReloadInsightsEvent>(_getInsightsByTopicOnUpdate);
  }
  void _getInsightsByTopic(
      GetInsightsEvent event, Emitter<InsightsState> emit) async {
    emit(InsightsLoading());

    final response = await getInsightsByTopicUseCase(
      InsightParms(topidId: event.topicId),
    );

    response.fold(
      (l) => emit(InsightsLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(InsightsLoaded(topic: r)),
    );
  }

  void _getInsightsByTopicOnUpdate(
      ReloadInsightsEvent event, Emitter<InsightsState> emit) async {
    final response = await getInsightsByTopicUseCase(
      InsightParms(topidId: event.topicId),
    );

    response.fold(
      (l) => emit(InsightsLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(InsightsLoaded(topic: r)),
    );
  }
}
