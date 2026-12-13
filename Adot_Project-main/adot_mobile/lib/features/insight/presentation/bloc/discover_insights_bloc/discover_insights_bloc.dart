import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_all_categories_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'discover_insights_event.dart';
part 'discover_insights_state.dart';

class DiscoverInsightsBloc
    extends Bloc<DiscoverInsightsBlocEvent, DiscoverInsightsBlocState> {
  GetAllCategoriesUseCase getAllCategoriesUseCase;
  GetSearchedInsightsUseCase getSearchedInsightsUseCase;

  DiscoverInsightsBloc(
      this.getAllCategoriesUseCase, this.getSearchedInsightsUseCase)
      : super(DiscoverInsightsBlocInitial()) {
    on<DiscoverInsightsGetCategoriesEvent>(_getAllCategories);
    on<DiscoverInsightsReloadCategoriesEvent>(_getAllCategoriesOnUpdate);
    on<GetAllSearchedInsightsEvent>(_getAllSearchedInsights);
  }

  void _getAllCategories(DiscoverInsightsBlocEvent event,
      Emitter<DiscoverInsightsBlocState> emit) async {
    emit(DiscoverInsightsBlocInitial());

    final response = await getAllCategoriesUseCase(NoParams());

    response.fold(
        (l) => emit(DiscoverInsightsCategoriesLoadingFailed(
            errorMessage: l.errorMessage)),
        (r) => emit(DiscoverInsightsCategoriesLoaded(categoryEntity: r)));
  }

  void _getAllCategoriesOnUpdate(DiscoverInsightsReloadCategoriesEvent event,
      Emitter<DiscoverInsightsBlocState> emit) async {
    final response = await getAllCategoriesUseCase(NoParams());
    response.fold((l) => null,
        (r) => emit(DiscoverInsightsCategoriesLoaded(categoryEntity: r)));
  }

  void _getAllSearchedInsights(GetAllSearchedInsightsEvent event,
      Emitter<DiscoverInsightsBlocState> emit) async {
    emit(AllSearchedInsightsLoading());
    final response = await getSearchedInsightsUseCase(
        SearchParams(searchQuery: event.searchQuery, insightType: 'all'));
    response.fold(
        (l) => emit(
            AllSearchedInsightsLoadingFailed(errorMessage: l.errorMessage)),
        (r) => emit(AllSearchedInsightsLoaded(insights: r)));
  }
}
