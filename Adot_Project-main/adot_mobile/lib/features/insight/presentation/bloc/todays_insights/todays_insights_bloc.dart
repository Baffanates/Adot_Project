import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_todays_insights_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'todays_insights_event.dart';
part 'todays_insights_state.dart';

class TodaysInsightsBloc
    extends Bloc<TodaysInsightsEvent, TodaysInsightsState> {
  GetTodaysInsightsUseCase getTodaysInsightsUseCase;
  GetSearchedInsightsUseCase getSearchedInsightsUseCase;
  TodaysInsightsBloc(
      this.getTodaysInsightsUseCase, this.getSearchedInsightsUseCase)
      : super(TodaysInsightsInitial()) {
    on<GetTodaysInsightsEvent>(_getTodaysInsights);
    on<GetTodaysSearchedInsightsEvent>(_getTodaysSearchedInsights);
  }
  void _getTodaysInsights(
      GetTodaysInsightsEvent event, Emitter<TodaysInsightsState> emit) async {
    emit(TodaysInsightssLoading());

    final response = await getTodaysInsightsUseCase(NoParams());

    response.fold(
      (l) => emit(TodaysInsightssLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(TodaysInsightssLoaded(insights: r, isSearch: false)),
    );
  }

  void _getTodaysSearchedInsights(GetTodaysSearchedInsightsEvent event,
      Emitter<TodaysInsightsState> emit) async {
    emit(TodaysInsightssLoading());

    final response = await getSearchedInsightsUseCase(
        SearchParams(searchQuery: event.searchQuery, insightType: 'todays'));

    response.fold(
      (l) => emit(TodaysInsightssLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(TodaysInsightssLoaded(insights: r, isSearch: true)),
    );
  }
}
