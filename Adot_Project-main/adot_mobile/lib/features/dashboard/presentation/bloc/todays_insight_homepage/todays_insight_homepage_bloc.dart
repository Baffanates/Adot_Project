import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_todays_insights_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'todays_insight_homepage_event.dart';
part 'todays_insight_homepage_state.dart';

class TodaysInsightHomepageBloc extends Bloc<TodaysInsightHomepageEvent, TodaysInsightHomepageState> {
  GetTodaysInsightsUseCase  getTodaysInsightsUseCase;
  TodaysInsightHomepageBloc(this.getTodaysInsightsUseCase) : super(TodaysInsightHomepageInitial()) {
    on<GetTodaysInsightHomepage>(_getTodaysInsights);
  }

  void _getTodaysInsights(
      GetTodaysInsightHomepage event, Emitter<TodaysInsightHomepageState> emit) async {
    emit(TodaysInsightHomepageLoading());

    final response = await getTodaysInsightsUseCase(NoParams());

    response.fold(
      (l) => emit(TodaysInsightHomepageLoadingFailed()),
      (r) => emit(TodaysInsightHomepageLoaded(insights: r)),
    );
  }
}
