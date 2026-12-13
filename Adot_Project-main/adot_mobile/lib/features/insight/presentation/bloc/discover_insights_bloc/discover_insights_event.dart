part of 'discover_insights_bloc.dart';

@immutable
sealed class DiscoverInsightsBlocEvent {}

class DiscoverInsightsGetCategoriesEvent implements DiscoverInsightsBlocEvent{}
class DiscoverInsightsReloadCategoriesEvent implements DiscoverInsightsBlocEvent{}
class GetAllSearchedInsightsEvent implements DiscoverInsightsBlocEvent{
  String searchQuery;
  GetAllSearchedInsightsEvent({required this.searchQuery});
}
