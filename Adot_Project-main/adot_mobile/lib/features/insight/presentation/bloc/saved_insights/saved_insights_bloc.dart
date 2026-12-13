import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_saved_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'saved_insights_event.dart';
part 'saved_insights_state.dart';

class SavedInsightsBloc extends Bloc<SavedInisightsEvent, SavedInisightsState> {
  GetSavedInsightsUseCase getSavedInsightsUseCase;
  GetSearchedInsightsUseCase getSearchedInsightsUseCase;
  SavedInsightsBloc(
      this.getSavedInsightsUseCase, this.getSearchedInsightsUseCase)
      : super(SavedInisightsInitial()) {
    on<GetSavedInsightsEvent>(_getSavedInsights);
    on<GetSearchedSavedInsightsEvent>(_getSearchedSavedInsights);
  }
  void _getSavedInsights(
      GetSavedInsightsEvent event, Emitter<SavedInisightsState> emit) async {
    emit(SavedInsightsLoading());

    final response = await getSavedInsightsUseCase(NoParams());

    response.fold(
      (l) => emit(SavedInsightsLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(SavedInsightsLoaded(topics: r, isSearch: false)),
    );
  }

  void _getSearchedSavedInsights(GetSearchedSavedInsightsEvent event,
      Emitter<SavedInisightsState> emit) async {
    emit(SavedInsightsLoading());

    final response = await getSearchedInsightsUseCase(
        SearchParams(searchQuery: event.searchQuery, insightType: 'saved'));

    response.fold(
      (l) => emit(SavedInsightsLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(SavedInsightsLoaded(topics: r, isSearch: true)),
    );
  }
}
