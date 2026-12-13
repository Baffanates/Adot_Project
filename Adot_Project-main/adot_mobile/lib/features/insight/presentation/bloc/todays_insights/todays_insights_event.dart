part of 'todays_insights_bloc.dart';

@immutable
sealed class TodaysInsightsEvent {}

class GetTodaysInsightsEvent extends TodaysInsightsEvent {}

class GetTodaysSearchedInsightsEvent extends TodaysInsightsEvent {
  String searchQuery;
  GetTodaysSearchedInsightsEvent({required this.searchQuery});
}

